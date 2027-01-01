import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.SubjectAlternativeName Tests` {}

extension `IETF.RFC.5280.SubjectAlternativeName Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.SubjectAlternativeName Tests`.Test.Unit {

    @Test
    func `Serializes a dNSName SAN to the known DER bytes`() throws {
        let san = IETF.RFC.`5280`.SubjectAlternativeName([
            .dNSName(ISO.`8824`.`1`.IA5String("example.com"))
        ])
        let fixture: [UInt8] = [
            0x30, 0x0d,
            0x82, 0x0b,
            0x65, 0x78, 0x61, 0x6d, 0x70, 0x6c, 0x65, 0x2e, 0x63, 0x6f, 0x6d,
        ]
        #expect(try derBytes(of: san) == fixture)
        #expect(try IETF.RFC.`5280`.SubjectAlternativeName(derEncoded: fixture) == san)
    }

    @Test(.tags(.`section 4.2.1.6`))
    func `Round-trips mixed name forms`() throws {
        let san = IETF.RFC.`5280`.SubjectAlternativeName([
            .dNSName(ISO.`8824`.`1`.IA5String("example.com")),
            .dNSName(ISO.`8824`.`1`.IA5String("www.example.com")),
            .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [0xc0, 0x00, 0x02, 0x01])),
            .rfc822Name(ISO.`8824`.`1`.IA5String("admin@example.com")),
        ])
        #expect(try roundTrips(san))
    }
}

extension `IETF.RFC.5280.SubjectAlternativeName Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.2.1.6`))
    func `An empty SAN is rejected at the wire boundary`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.SubjectAlternativeName(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.SubjectAlternativeName([]))
        }
    }

    @Test
    func `The extension bridge defaults to non-critical`() throws {
        let san = IETF.RFC.`5280`.SubjectAlternativeName([.dNSName(ISO.`8824`.`1`.IA5String("example.com"))])
        let certificateExtension = try san.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.subjectAlternativeName)
        #expect(try IETF.RFC.`5280`.SubjectAlternativeName(certificateExtension) == san)

        let critical = try san.makeExtension(criticality: .critical)
        #expect(critical.critical)
    }
}
