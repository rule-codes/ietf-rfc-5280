import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.GeneralSubtree+GeneralName Tests` {
    private typealias Name = IETF.RFC.`5280`.GeneralName

    private func contains(_ base: Name, _ name: Name) -> Bool {
        IETF.RFC.`5280`.GeneralSubtree(base: base).contains(name)
    }

    private func overlaps(_ base: Name, _ name: Name) -> Bool {
        IETF.RFC.`5280`.GeneralSubtree(base: base).overlaps(name)
    }

    private func isInside(_ base: Name, _ name: Name) -> Bool {
        self.contains(base, name) && self.overlaps(base, name)
    }

    private func isOutside(_ base: Name, _ name: Name) -> Bool {
        !self.contains(base, name) && !self.overlaps(base, name)
    }

    private func isUnclear(_ base: Name, _ name: Name) -> Bool {
        !self.contains(base, name) && self.overlaps(base, name)
    }

    private func directory(_ values: ISO.`8825`.`1`.`Any`...) -> Name {
        .directoryName(
            IETF.RFC.`5280`.Name(
                values.map { value in
                    IETF.RFC.`5280`.RelativeDistinguishedName([IETF.RFC.`5280`.AttributeTypeAndValue(type: [2, 5, 4, 10], value: value)])
                }
            )
        )
    }

    private func utf8(_ text: String) throws -> ISO.`8825`.`1`.`Any` {
        try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String(text))
    }

    @Test
    func `DNS names are inside a domain and below it`() {
        #expect(self.isInside(.dNSName("example.com"), .dNSName("example.com")))
        #expect(self.isInside(.dNSName("example.com"), .dNSName("a.b.EXAMPLE.com")))
        #expect(self.isInside(.dNSName(""), .dNSName("example.com")))
        #expect(self.isOutside(.dNSName("example.com"), .dNSName("badexample.com")))
        #expect(self.isUnclear(.dNSName("example.com"), .dNSName("a..example.org")))
        #expect(self.isUnclear(.dNSName(".example.com"), .dNSName("a.example.com")))
    }

    @Test
    func `A wildcard is inside only with every host it stands for`() {
        #expect(self.isInside(.dNSName("example.com"), .dNSName("*.example.com")))
        #expect(self.isUnclear(.dNSName("a.example.com"), .dNSName("*.example.com")))
        #expect(self.isOutside(.dNSName("b.a.example.com"), .dNSName("*.example.com")))
        #expect(self.isOutside(.dNSName("example.org"), .dNSName("*.example.com")))
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `Mailboxes match a host or a domain`() {
        #expect(self.isInside(.rfc822Name("example.com"), .rfc822Name("a@example.com")))
        #expect(self.isOutside(.rfc822Name("example.com"), .rfc822Name("a@host.example.com")))
        #expect(self.isInside(.rfc822Name(".example.com"), .rfc822Name("a@host.example.com")))
        #expect(self.isOutside(.rfc822Name(".example.com"), .rfc822Name("a@example.com")))
    }

    @Test(.tags(.`section 4.2.1.10`), arguments: ["a@example.com", "A@example.com", "a@example.org", "\"a\"@example.com"])
    func `A constraint on one mailbox, which RFC 9549 section 2.2 removed, is unclear for every mailbox`(address: String) throws {
        #expect(self.isUnclear(.rfc822Name("a@example.com"), .rfc822Name(try ISO.`8824`.`1`.IA5String(address))))
    }

    @Test
    func `A mailbox that has no one reading is unclear`() {
        #expect(self.isInside(.rfc822Name("example.com"), .rfc822Name("\"a\"@example.com")))
        #expect(self.isUnclear(.rfc822Name("example.com"), .rfc822Name("a@example.org <a@example.com>")))
        #expect(self.isUnclear(.rfc822Name("example.com"), .rfc822Name("example.com")))
        #expect(self.isUnclear(.rfc822Name("a@"), .rfc822Name("a@example.com")))
        #expect(self.isUnclear(.rfc822Name(""), .rfc822Name("a@example.com")))
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `URIs match by the host of their authority`() {
        let site: Name = .uniformResourceIdentifier("https://user@host.example.com:8443/path?q=other.org")
        #expect(self.isInside(.uniformResourceIdentifier("host.example.com"), site))
        #expect(self.isInside(.uniformResourceIdentifier(".example.com"), site))
        #expect(self.isOutside(.uniformResourceIdentifier("example.com"), site))
        #expect(self.isOutside(.uniformResourceIdentifier("other.org"), site))
        #expect(self.isUnclear(.uniformResourceIdentifier("https://host.example.com"), site))
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `A URI without a host name is unclear`() {
        #expect(self.isUnclear(.uniformResourceIdentifier(".example.com"), .uniformResourceIdentifier("urn:example:a")))
        #expect(self.isUnclear(.uniformResourceIdentifier(".example.com"), .uniformResourceIdentifier("https://192.0.2.1/")))
        #expect(self.isUnclear(.uniformResourceIdentifier(".example.com"), .uniformResourceIdentifier("https://[2001:db8::1]/")))
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `IP addresses match by their network`() {
        let network: Name = .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 0, 255, 255, 255, 0]))
        #expect(self.isInside(network, .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 7]))))
        #expect(self.isOutside(network, .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 3, 7]))))
        #expect(self.isOutside(network, .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: ArraySlice(repeating: 0, count: 16)))))
        #expect(self.isUnclear(network, .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2]))))
        let gaps: Name = .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 0, 255, 0, 255, 0]))
        #expect(self.isUnclear(gaps, .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 7]))))
        let short: Name = .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 0]))
        #expect(self.isUnclear(short, .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 7]))))
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `Directory names match by their first names`() throws {
        let base = self.directory(try self.utf8("Example"))
        #expect(self.isInside(base, self.directory(try self.utf8("Example"), try self.utf8("Unit"))))
        #expect(self.isInside(self.directory(), base))
        #expect(self.isOutside(base, self.directory(try self.utf8("Other"), try self.utf8("Example"))))
        #expect(self.isOutside(base, self.directory()))
    }

    @Test
    func `Directory names compare without case, extra spaces or string type`() throws {
        let base = self.directory(try self.utf8("Example Inc"))
        let printable = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString(" EXAMPLE   inc "))
        let bmp = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.BMPString("Example Inc"))
        let universal = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UniversalString("Example Inc"))
        let teletex = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.TeletexString(contentBytes: ArraySlice("Example Inc".utf8)))
        #expect(self.isInside(base, self.directory(printable)))
        #expect(self.isInside(base, self.directory(bmp)))
        #expect(self.isInside(base, self.directory(universal)))
        #expect(self.isUnclear(base, self.directory(teletex)))
    }

    @Test
    func `Relative names of several attributes match in any order`() throws {
        func names(_ attributes: (ISO.`8824`.`1`.ObjectIdentifier, String)...) throws -> Name {
            .directoryName(
                IETF.RFC.`5280`.Name([
                    IETF.RFC.`5280`.RelativeDistinguishedName(
                        try attributes.map { IETF.RFC.`5280`.AttributeTypeAndValue(type: $0.0, value: try utf8($0.1)) }
                    )
                ])
            )
        }
        let base = try names(([2, 5, 4, 10], "a"), ([2, 5, 4, 11], "b"))
        #expect(self.isInside(base, try names(([2, 5, 4, 11], "B"), ([2, 5, 4, 10], "A"))))
        #expect(self.isOutside(base, try names(([2, 5, 4, 10], "a"))))
        #expect(self.isOutside(base, try names(([2, 5, 4, 10], "a"), ([2, 5, 4, 3], "b"))))
        #expect(self.isOutside(base, try names(([2, 5, 4, 10], "a"), ([2, 5, 4, 10], "b"))))
        let twice = try names(([2, 5, 4, 10], "a"), ([2, 5, 4, 10], "b"))
        #expect(self.isInside(twice, twice))
        #expect(self.isOutside(twice, try names(([2, 5, 4, 10], "a"), ([2, 5, 4, 10], "c"))))
    }

    @Test
    func `Names of another form are outside`() {
        #expect(self.isOutside(.dNSName("example.com"), .rfc822Name("a@example.com")))
        #expect(self.isOutside(.registeredID([1, 2, 3]), .dNSName("example.com")))
    }

    @Test
    func `Forms that are not matched are unclear`() throws {
        let other: Name = .otherName(IETF.RFC.`5280`.OtherName(typeID: [1, 2, 3], value: try self.utf8("a")))
        let party: Name = .ediPartyName(IETF.RFC.`5280`.EDIPartyName(partyName: .utf8String("a")))
        let address: Name = .x400Address(IETF.RFC.`5280`.ORAddress(standardAttributes: .init()))
        for name in [other, party, address, .registeredID([1, 2, 3])] {
            #expect(self.isUnclear(name, name))
        }
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `A subtree with a distance is unclear`() {
        let subtree = IETF.RFC.`5280`.GeneralSubtree(base: .dNSName("example.com"), minimum: 1)
        #expect(!subtree.contains(.dNSName("a.example.com")))
        #expect(subtree.overlaps(.dNSName("example.org")))
    }
}

extension `IETF.RFC.5280.GeneralSubtree+GeneralName Tests` {
    @Test
    func `A mailbox outside ASCII is compared by its host only`() throws {
        func mailbox(_ text: String) throws -> Name {
            .otherName(IETF.RFC.`5280`.OtherName(typeID: IETF.RFC.`5280`.OtherName.smtpUTF8Mailbox, value: try self.utf8(text)))
        }
        #expect(self.isInside(.rfc822Name("example.com"), try mailbox("é@example.com")))
        #expect(self.isOutside(.rfc822Name("example.com"), try mailbox("é@example.org")))
        #expect(self.isUnclear(.rfc822Name("a@example.com"), try mailbox("é@example.com")))
        #expect(self.isUnclear(.rfc822Name("a@example.com"), try mailbox("é@example.org")))
        #expect(self.isUnclear(.rfc822Name("a@"), try mailbox("é@example.com")))
        #expect(self.isUnclear(.rfc822Name("example.com"), try mailbox("@example.com")))
        #expect(self.isUnclear(.rfc822Name("example.com"), try mailbox("example.com")))
    }

    @Test
    func `A domain or a URI that cannot be read is unclear`() {
        let site: Name = .uniformResourceIdentifier("https://host.example.com/")
        #expect(self.isUnclear(.uniformResourceIdentifier(".example..com"), site))
        #expect(self.isUnclear(.uniformResourceIdentifier(".example.com"), .uniformResourceIdentifier("https://[")))
    }

    @Test
    func `One unreadable attribute of several leaves the whole relative name unclear`() throws {
        let teletex = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.TeletexString(contentBytes: [0x61]))
        func name(_ first: ISO.`8825`.`1`.`Any`, _ second: String) throws -> Name {
            .directoryName(
                IETF.RFC.`5280`.Name([
                    IETF.RFC.`5280`.RelativeDistinguishedName([
                        IETF.RFC.`5280`.AttributeTypeAndValue(type: [2, 5, 4, 10], value: first),
                        IETF.RFC.`5280`.AttributeTypeAndValue(type: [2, 5, 4, 11], value: try self.utf8(second)),
                    ])
                ])
            )
        }
        #expect(self.isUnclear(try name(try self.utf8("a"), "b"), try name(teletex, "b")))
        #expect(self.isOutside(try name(try self.utf8("a"), "b"), try name(teletex, "c")))
    }
}
