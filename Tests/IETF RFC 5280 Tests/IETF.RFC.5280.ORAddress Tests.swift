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

    @Test(.tags(.`section A.1`))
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

    @Test(.tags(.`section A.1`))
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

    @Test(.tags(.`section A.1`))
    func `A value over its upper bound is read and does not conform`() throws {
        var address = try self.address()
        address.standardAttributes.organizationName = try .init(String(repeating: "a", count: 65))
        #expect(!address.isRFC5280Conformant)
        let bytes = try derBytes(of: IETF.RFC.`5280`.GeneralName.x400Address(address))
        #expect(try IETF.RFC.`5280`.GeneralName(derEncoded: bytes) == .x400Address(address))
    }

    @Test
    func `An address on its own is read and written, with every selector of a presentation address`() throws {
        #expect(try roundTrips(try self.address()))
        #expect(
            try roundTrips(
                ORAddress.PresentationAddress(
                    pSelector: .init(contentBytes: [1]),
                    sSelector: .init(contentBytes: [2]),
                    tSelector: .init(contentBytes: [3]),
                    networkAddresses: [.init(contentBytes: [4])]
                )
            )
        )
    }

    @Test
    func `Addresses that list the same extension attributes in another order are one address`() throws {
        let address = try self.address()
        var reordered = address
        reordered.extensionAttributes?.reverse()
        #expect(address == reordered)
        #expect(address.hashValue == reordered.hashValue)
        #expect(Set([address, reordered]).count == 1)
    }

    @Test
    func `The terminal types have the numbers of the standard`() {
        let types: [ORAddress.TerminalType] = [.telex, .teletex, .g3Facsimile, .g4Facsimile, .ia5Terminal, .videotex]
        #expect(types.map(\.number) == [3, 4, 5, 6, 7, 8])
    }

    @Test
    func `Teletex unit names and domain-defined attributes conform only within their bounds`() {
        let short = ISO.`8824`.`1`.TeletexString(contentBytes: [0x4A])
        let long = ISO.`8824`.`1`.TeletexString(contentBytes: ArraySlice(repeating: 0x4A, count: 129))
        #expect(ORAddress.ExtensionAttribute.teletexOrganizationalUnitNames([short]).isRFC5280Conformant)
        #expect(!ORAddress.ExtensionAttribute.teletexOrganizationalUnitNames([long]).isRFC5280Conformant)
        #expect(ORAddress.ExtensionAttribute.teletexDomainDefinedAttributes([.init(type: short, value: short)]).isRFC5280Conformant)
        #expect(!ORAddress.ExtensionAttribute.teletexDomainDefinedAttributes([.init(type: short, value: long)]).isRFC5280Conformant)
    }
}
