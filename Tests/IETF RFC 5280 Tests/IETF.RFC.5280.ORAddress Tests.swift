import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

private typealias ORAddress = IETF.RFC.`5280`.ORAddress

@Suite
struct `IETF.RFC.5280.ORAddress Tests` {

    private func address() throws -> ORAddress {
        ORAddress(
            standardAttributes: .init(
                countryName: .iso3166Alpha2(try .init("NL")),
                administrationDomainName: .printable(try .init(" ")),
                networkAddress: try .init("31612345678"),
                terminalIdentifier: .init("T1"),
                privateDomainName: .numeric(try .init("12")),
                organizationName: .init("Example"),
                numericUserIdentifier: try .init("42"),
                personalName: .init(surname: try .init("Jansen"), givenName: .init("Jan"), initials: .init("J")),
                organizationalUnitNames: [try .init("Sales"), try .init("North")]
            ),
            domainDefinedAttributes: [.init(type: try .init("RFC-822"), value: try .init("jan"))],
            extensionAttributes: [
                .commonName(try .init("Jan Jansen")),
                .teletexPersonalName(.init(surname: .init(contentBytes: [0x4A]))),
                .physicalDeliveryCountryName(.x121DCC(try .init("204"))),
                .postalCode(.printable(try .init("1234 AB"))),
                .postal(.streetAddress, .init(printableString: .init("Main Street 1"))),
                .unformattedPostalAddress(.init(printableAddress: [try .init("Main Street 1")])),
                .extendedNetworkAddress(.e163(number: try .init("31612345678"), subAddress: try .init("1"))),
                .terminalType(.telex),
                .other(type: 200, value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String("x"))),
            ]
        )
    }

    @Test
    func `An address with standard, domain-defined and extension attributes is read and written`() throws {
        let name = IETF.RFC.`5280`.GeneralName.x400Address(try self.address())
        let bytes = try derBytes(of: name)
        let read = try IETF.RFC.`5280`.GeneralName(derEncoded: bytes)
        #expect(try derBytes(of: read) == bytes)
        guard case .x400Address(let address) = read else {
            Issue.record("Expected the x400Address arm")
            return
        }
        #expect(address.standardAttributes == (try self.address()).standardAttributes)
        #expect(address.extensionAttributes?.count == 9)
        #expect(address.isRFC5280Conformant)
    }

    @Test
    func `A presentation address is read and written`() throws {
        let bytes: [UInt8] = [
            0x31, 0x14, 0x30, 0x12, 0x80, 0x01, 0x16, 0xA1, 0x0D, 0xA0, 0x0B, 0xA3, 0x09, 0x31, 0x07, 0x04, 0x05, 0x01, 0x02, 0x03,
            0x04, 0x05,
        ]
        let attribute = ORAddress.ExtensionAttribute.extendedNetworkAddress(
            .presentation(.init(networkAddresses: [ISO.`8824`.`1`.OctetString(contentBytes: [1, 2, 3, 4, 5])]))
        )
        let address = ORAddress(standardAttributes: .init(), extensionAttributes: [attribute])
        let written = try derBytes(of: IETF.RFC.`5280`.GeneralName.x400Address(address))
        #expect(written.suffix(bytes.count - 4).elementsEqual(bytes.suffix(bytes.count - 4)))
        #expect(try IETF.RFC.`5280`.GeneralName(derEncoded: written) == .x400Address(address))
    }

    @Test
    func `A value over its upper bound is read and does not conform`() throws {
        var address = try self.address()
        address.standardAttributes.organizationName = try .init(String(repeating: "a", count: 65))
        #expect(!address.isRFC5280Conformant)
        let bytes = try derBytes(of: IETF.RFC.`5280`.GeneralName.x400Address(address))
        #expect(try IETF.RFC.`5280`.GeneralName(derEncoded: bytes) == .x400Address(address))
    }
}
