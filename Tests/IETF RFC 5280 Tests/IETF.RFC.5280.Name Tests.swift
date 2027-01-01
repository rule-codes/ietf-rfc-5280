import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Name Tests` {}

extension `IETF.RFC.5280.Name Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.Name Tests`.Test.Unit {

    @Test
    func `An RDN compares as a SET, not by attribute order`() throws {
        let country = IETF.RFC.`5280`.AttributeTypeAndValue(
            type: [2, 5, 4, 6],
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("NL"))
        )
        let commonName = IETF.RFC.`5280`.AttributeTypeAndValue(
            type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Test"))
        )

        let oneOrder = IETF.RFC.`5280`.RelativeDistinguishedName([country, commonName])
        let otherOrder = IETF.RFC.`5280`.RelativeDistinguishedName([commonName, country])

        #expect(try derBytes(of: oneOrder) == (try derBytes(of: otherOrder)))
        #expect(oneOrder == otherOrder)
        #expect(oneOrder.hashValue == otherOrder.hashValue)

        #expect(IETF.RFC.`5280`.RelativeDistinguishedName([country]) != oneOrder)
    }

    @Test
    func `Equal RDNs hold each attribute the same number of times`() throws {
        typealias RDN = IETF.RFC.`5280`.RelativeDistinguishedName
        let (one, two) = try (Sample.attribute([2, 5, 4, 3], ISO.`8824`.`1`.UTF8String("One")), Sample.attribute([2, 5, 4, 3], ISO.`8824`.`1`.UTF8String("Two")))
        #expect(RDN([one, one, two]) == RDN([one, two, one]))
        #expect(RDN([one, one, two]) != RDN([one, two, two]))
        #expect(RDN([one, one, one]) != RDN([one, one, two]))
    }

    @Test
    func `An attribute compares its values as a SET`() throws {
        let netherlands = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("NL"))
        let belgium = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("BE"))

        let oneOrder = IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [netherlands, belgium])
        let otherOrder = IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [belgium, netherlands])

        #expect(try derBytes(of: oneOrder) == (try derBytes(of: otherOrder)))
        #expect(oneOrder == otherOrder)
        #expect(oneOrder.hashValue == otherOrder.hashValue)
        #expect(IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [netherlands]) != oneOrder)
    }

    @Test
    func `Serializes CN=Test to the known DER bytes`() throws {
        let name = IETF.RFC.`5280`.Name([
            IETF.RFC.`5280`.RelativeDistinguishedName([
                IETF.RFC.`5280`.AttributeTypeAndValue(
                    type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
                    value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Test"))
                )
            ])
        ])
        let fixture: [UInt8] = [
            0x30, 0x0f,
            0x31, 0x0d,
            0x30, 0x0b,
            0x06, 0x03, 0x55, 0x04, 0x03,
            0x13, 0x04, 0x54, 0x65, 0x73, 0x74,
        ]
        #expect(try derBytes(of: name) == fixture)
        #expect(try IETF.RFC.`5280`.Name(derEncoded: fixture) == name)
        #expect(!name.isEmpty)
    }

    @Test
    func `Attribute value reads back as a DirectoryString`() throws {
        let attribute = IETF.RFC.`5280`.AttributeTypeAndValue(
            type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Test"))
        )
        let directoryString = try attribute.directoryStringValue()
        guard case .printableString = directoryString else {
            Issue.record("Expected the printableString arm")
            return
        }
        #expect(directoryString.isRFC5280Preferred)
    }

    @Test(.tags(.`section 4.1.2.4`))
    func `Round-trips a multi-RDN name`() throws {
        let name = IETF.RFC.`5280`.Name([
            IETF.RFC.`5280`.RelativeDistinguishedName([
                IETF.RFC.`5280`.AttributeTypeAndValue(
                    type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.countryName,
                    value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("US"))
                )
            ]),
            IETF.RFC.`5280`.RelativeDistinguishedName([
                IETF.RFC.`5280`.AttributeTypeAndValue(
                    type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.organizationName,
                    value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Org"))
                )
            ]),
            IETF.RFC.`5280`.RelativeDistinguishedName([
                IETF.RFC.`5280`.AttributeTypeAndValue(
                    type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
                    value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String("Tëst"))
                )
            ]),
        ])
        let bytes = try derBytes(of: name)
        let reparsed = try IETF.RFC.`5280`.Name(derEncoded: bytes)
        #expect(reparsed == name)
        #expect(try derBytes(of: reparsed) == bytes)
    }
}

extension `IETF.RFC.5280.Name Tests`.Test.`Edge Case` {

    @Test
    func `Multi-valued RDN serializes in canonical SET OF order`() throws {
        let commonName = IETF.RFC.`5280`.AttributeTypeAndValue(
            type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Test"))
        )
        let organization = IETF.RFC.`5280`.AttributeTypeAndValue(
            type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.organizationName,
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Org"))
        )
        let oneOrder = try derBytes(of: IETF.RFC.`5280`.RelativeDistinguishedName([commonName, organization]))
        let otherOrder = try derBytes(of: IETF.RFC.`5280`.RelativeDistinguishedName([organization, commonName]))
        #expect(oneOrder == otherOrder)
    }

    @Test
    func `The empty name round-trips as an empty sequence`() throws {
        let empty = IETF.RFC.`5280`.Name([])
        #expect(empty.isEmpty)
        #expect(try derBytes(of: empty) == [0x30, 0x00])
        #expect(try IETF.RFC.`5280`.Name(derEncoded: [0x30, 0x00]) == empty)
    }

    @Test(.tags(.`section 4.1.2.4`))
    func `An empty RDN is rejected at the wire boundary`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.RelativeDistinguishedName(derEncoded: [0x31, 0x00])
        }
    }
}
