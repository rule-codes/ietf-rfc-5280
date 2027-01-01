import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.IssuerAlternativeName Tests` {}

extension `IETF.RFC.5280.IssuerAlternativeName Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.IssuerAlternativeName Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.1.7`))
    func `A dNSName issuer alternative name round-trips`() throws {
        let names = IETF.RFC.`5280`.IssuerAlternativeName([
            .dNSName(ISO.`8824`.`1`.IA5String("ca.example.com"))
        ])
        #expect(try roundTrips(names))
    }

    @Test(.tags(.`section 4.2.1.7`))
    func `The extension bridge defaults to non-critical`() throws {
        let names = IETF.RFC.`5280`.IssuerAlternativeName([
            .rfc822Name(ISO.`8824`.`1`.IA5String("ca@example.com"))
        ])
        let certificateExtension = try names.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 18])
        #expect(try IETF.RFC.`5280`.IssuerAlternativeName(certificateExtension) == names)
    }

    @Test(.tags(.`section 4.2.1.8`))
    func `Subject directory attributes round-trip`() throws {
        let attributes = IETF.RFC.`5280`.SubjectDirectoryAttributes([
            IETF.RFC.`5280`.Attribute(
                type: [2, 5, 4, 6],
                values: [try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("NL"))]
            )
        ])
        #expect(try roundTrips(attributes))

        let certificateExtension = try attributes.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 9])
        #expect(try IETF.RFC.`5280`.SubjectDirectoryAttributes(certificateExtension) == attributes)
    }

    @Test
    func `An attribute with several values canonicalises their order`() throws {
        let netherlands = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("NL"))
        let belgium = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("BE"))

        let unordered = IETF.RFC.`5280`.SubjectDirectoryAttributes([
            IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [netherlands, belgium])
        ])
        let reparsed = try IETF.RFC.`5280`.SubjectDirectoryAttributes(derEncoded: try derBytes(of: unordered))
        #expect(try #require(reparsed.attributes.first).values == [belgium, netherlands])

        #expect(
            try roundTrips(
                IETF.RFC.`5280`.SubjectDirectoryAttributes([
                    IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [belgium, netherlands])
                ])
            )
        )
    }
}

extension `IETF.RFC.5280.IssuerAlternativeName Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.2.1.7`))
    func `An empty issuer alternative name is rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.IssuerAlternativeName(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.IssuerAlternativeName([]))
        }
    }

    @Test(.tags(.`section 4.2.1.8`))
    func `Empty subject directory attributes are rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.SubjectDirectoryAttributes(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.SubjectDirectoryAttributes([]))
        }
    }
}
