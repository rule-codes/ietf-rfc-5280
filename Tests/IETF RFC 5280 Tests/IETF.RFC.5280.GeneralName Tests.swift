import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.GeneralName Tests` {}

extension `IETF.RFC.5280.GeneralName Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.GeneralName Tests`.Test.Unit {

    @Test
    func `dNSName serializes with implicit context tag 2`() throws {
        let name = IETF.RFC.`5280`.GeneralName.dNSName(ISO.`8824`.`1`.IA5String("example.com"))
        let fixture: [UInt8] = [
            0x82, 0x0b,
            0x65, 0x78, 0x61, 0x6d, 0x70, 0x6c, 0x65, 0x2e, 0x63, 0x6f, 0x6d,
        ]
        #expect(try derBytes(of: name) == fixture)
        #expect(try IETF.RFC.`5280`.GeneralName(derEncoded: fixture) == name)
    }

    @Test
    func `iPAddress serializes with implicit context tag 7`() throws {
        let name = IETF.RFC.`5280`.GeneralName.iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [0xc0, 0x00, 0x02, 0x01]))
        let fixture: [UInt8] = [0x87, 0x04, 0xc0, 0x00, 0x02, 0x01]
        #expect(try derBytes(of: name) == fixture)
        #expect(try IETF.RFC.`5280`.GeneralName(derEncoded: fixture) == name)
    }

    @Test
    func `directoryName wraps the Name in a constructed explicit tag`() throws {
        let directoryName = IETF.RFC.`5280`.Name([
            IETF.RFC.`5280`.RelativeDistinguishedName([
                IETF.RFC.`5280`.AttributeTypeAndValue(
                    type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
                    value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Test"))
                )
            ])
        ])
        let name = IETF.RFC.`5280`.GeneralName.directoryName(directoryName)
        let fixture: [UInt8] = [
            0xa4, 0x11,
            0x30, 0x0f,
            0x31, 0x0d,
            0x30, 0x0b,
            0x06, 0x03, 0x55, 0x04, 0x03,
            0x13, 0x04, 0x54, 0x65, 0x73, 0x74,
        ]
        #expect(try derBytes(of: name) == fixture)
        #expect(try IETF.RFC.`5280`.GeneralName(derEncoded: fixture) == name)
    }

    @Test(.tags(.`section 4.2.1.6`, .`section A.2`))
    func `All constructed arms round-trip`() throws {
        #expect(try roundTrips(IETF.RFC.`5280`.GeneralName.rfc822Name(ISO.`8824`.`1`.IA5String("user@example.com"))))
        #expect(try roundTrips(IETF.RFC.`5280`.GeneralName.uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("https://example.com/"))))
        #expect(try roundTrips(IETF.RFC.`5280`.GeneralName.registeredID([1, 3, 6, 1, 4, 1, 99999])))
        #expect(
            try roundTrips(
                IETF.RFC.`5280`.GeneralName.otherName(
                    IETF.RFC.`5280`.OtherName(
                        typeID: [1, 3, 6, 1, 4, 1, 99999, 1],
                        value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String("value"))
                    )
                )
            )
        )
        #expect(
            try roundTrips(
                IETF.RFC.`5280`.GeneralName.ediPartyName(
                    IETF.RFC.`5280`.EDIPartyName(
                        nameAssigner: .printableString(ISO.`8824`.`1`.PrintableString("Assigner")),
                        partyName: .utf8String(ISO.`8824`.`1`.UTF8String("Party"))
                    )
                )
            )
        )
        #expect(
            try roundTrips(
                IETF.RFC.`5280`.GeneralName.ediPartyName(
                    IETF.RFC.`5280`.EDIPartyName(partyName: .utf8String(ISO.`8824`.`1`.UTF8String("Party")))
                )
            )
        )
    }

    @Test(.tags(.`section 4.2.1.6`))
    func `OtherName and EDIPartyName encode as sequences outside a GeneralName`() throws {
        let other = IETF.RFC.`5280`.OtherName(
            typeID: [1, 3, 6, 1, 4, 1, 99999, 1],
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String("value"))
        )
        #expect(try derBytes(of: other).first == 0x30)
        #expect(try roundTrips(other))

        let party = IETF.RFC.`5280`.EDIPartyName(partyName: .utf8String(ISO.`8824`.`1`.UTF8String("Party")))
        #expect(try derBytes(of: party).first == 0x30)
        #expect(try roundTrips(party))
    }
}

extension `IETF.RFC.5280.GeneralName Tests`.Test.`Edge Case` {

    @Test
    func `Rejects a universal-class node`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.GeneralName(derEncoded: [0x16, 0x01, 0x41])
        }
    }

    @Test
    func `Rejects an unknown context tag`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.GeneralName(derEncoded: [0x89, 0x01, 0x41])
        }
    }

    @Test
    func `x400Address content is preserved byte-for-byte`() throws {
        let fixture: [UInt8] = [0xa3, 0x02, 0x30, 0x00]
        let name = try IETF.RFC.`5280`.GeneralName(derEncoded: fixture)
        guard case .x400Address = name else {
            Issue.record("Expected the x400Address arm")
            return
        }
        #expect(try derBytes(of: name) == fixture)
    }
}

extension `IETF.RFC.5280.GeneralName Tests`.Test.Unit {
    @Test
    func `accessors read the domain and the addresses`() {
        let dns = IETF.RFC.`5280`.GeneralName.dNSName(ISO.`8824`.`1`.IA5String("example.com"))
        #expect(dns.domain != nil)
        #expect(dns.ipv4Address == nil)
        let wildcard = IETF.RFC.`5280`.GeneralName.dNSName(ISO.`8824`.`1`.IA5String("*.example.com"))
        #expect(wildcard.domain == nil)
        #expect(wildcard.wildcardParent == dns.domain)
        let v4 = IETF.RFC.`5280`.GeneralName.iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [0xc0, 0x00, 0x02, 0x01]))
        #expect(v4.ipv4Address != nil)
        #expect(v4.ipv6Address == nil)
        #expect(v4.domain == nil)
        let v6 = IETF.RFC.`5280`.GeneralName.iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [UInt8](repeating: 1, count: 16)[...]))
        #expect(v6.ipv6Address != nil)
        #expect(v6.ipv4Address == nil)
    }
}

extension `IETF.RFC.5280.GeneralName Tests`.Test.`Edge Case` {
    @Test
    func `Only the name of its own form has a wildcard parent or an address`() {
        let address: IETF.RFC.`5280`.GeneralName = .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 1]))
        #expect(address.wildcardParent == nil)
        #expect(IETF.RFC.`5280`.GeneralName.dNSName("*.example.com").ipv6Address == nil)
        #expect(IETF.RFC.`5280`.GeneralName.dNSName("*.example.com").ipv4Address == nil)
    }
}
