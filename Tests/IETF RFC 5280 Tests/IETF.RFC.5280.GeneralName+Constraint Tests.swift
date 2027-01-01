import IETF_RFC_5280
import ISO_8824_1
import Testing

@Suite
struct `IETF.RFC.5280.GeneralName+Constraint Tests` {
    private func conforms(_ base: IETF.RFC.`5280`.GeneralName) -> Bool {
        IETF.RFC.`5280`.NameConstraints(excludedSubtrees: [IETF.RFC.`5280`.GeneralSubtree(base: base)]).isRFC5280Conformant
    }

    @Test(
        .tags(.`section 4.2.1.10`),
        arguments: [
            ("host.example.com", true), (".example.com", true), ("", false), (".", false), ("http://example.com/", false), ("a_b", false),
        ]
    )
    func `A constraint on URIs is a host or a domain`(constraint: String, expected: Bool) throws {
        #expect(conforms(try Sample.uri(constraint)) == expected)
    }

    @Test(
        .tags(.`section 4.2.1.10`),
        arguments: [
            ("root@example.com", false), ("example.com", true), (".example.com", true), ("root@", false), ("", false), ("a b", false),
        ]
    )
    func `A constraint on mail addresses is a host or a domain, never one mailbox`(constraint: String, expected: Bool) throws {
        #expect(conforms(.rfc822Name(try ISO.`8824`.`1`.IA5String(constraint))) == expected)
    }

    @Test(arguments: [("host.example.com", true), ("", true), (".example.com", false), ("*.example.com", false)])
    func `A constraint on DNS names is a name or empty`(constraint: String, expected: Bool) throws {
        #expect(conforms(try Sample.dns(constraint)) == expected)
    }

    @Test(
        .tags(.`section 4.2.1.10`),
        arguments: [
            ([0xC0, 0x00, 0x02, 0x00, 0xFF, 0xFF, 0xFF, 0x00], true),
            ([UInt8](repeating: 0, count: 32), true),
            ([0xC0, 0x00, 0x02, 0x00], false),
            ([0xC0, 0x00, 0x02, 0x00, 0xFF, 0x00, 0xFF, 0x00], false),
        ] as [([UInt8], Bool)]
    )
    func `A constraint on IP addresses is a range of 8 or 32 octets`(octets: [UInt8], expected: Bool) {
        #expect(conforms(.iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: ArraySlice(octets)))) == expected)
    }

    @Test
    func `A constraint on a name of another form has no syntax of its own`() throws {
        #expect(conforms(.directoryName(try Sample.name("Subject"))))
        #expect(conforms(.registeredID([1, 2, 3])))
    }

    @Test
    func `A certificate with a constraint that is no range does not conform`() throws {
        let range = IETF.RFC.`5280`.GeneralName.iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 0]))
        let constraints = IETF.RFC.`5280`.NameConstraints(permittedSubtrees: [IETF.RFC.`5280`.GeneralSubtree(base: range)])
        #expect(try !Sample.certificate(Sample.certificateAuthority() + [constraints.makeExtension()]).isRFC5280Conformant)
    }
}
