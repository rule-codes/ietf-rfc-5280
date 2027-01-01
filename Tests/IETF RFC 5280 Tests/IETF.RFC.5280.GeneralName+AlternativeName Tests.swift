import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.GeneralName+AlternativeName Tests` {
    @Test(.tags(.`section 4.2.1.6`, .`section 4.2.1.7`))
    func `Alternative names are not empty`() throws {
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([try Sample.dns("example.com")]).isRFC5280Conformant)
        for empty in [
            try Sample.dns(""), try Sample.dns(" "), try Sample.uri("relative/path"),
            .iPAddress(ISO.`8824`.`1`.OctetString(contentBytes: [1, 2, 3])),
            .directoryName(IETF.RFC.`5280`.Name([])),
        ] {
            let names = IETF.RFC.`5280`.SubjectAlternativeName([empty])
            #expect(!names.isRFC5280Conformant, "\(empty)")
            #expect(!IETF.RFC.`5280`.IssuerAlternativeName([empty]).isRFC5280Conformant)
            #expect(try !Sample.certificate([Sample.authorityKey(), names.makeExtension()]).isRFC5280Conformant)
        }
    }
}

extension `IETF.RFC.5280.GeneralName+AlternativeName Tests` {
    @Test
    func `A URI that cannot be read is no alternative name and a form without a rule is one`() throws {
        #expect(!IETF.RFC.`5280`.SubjectAlternativeName([.uniformResourceIdentifier("http://[")]).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([.registeredID([1, 2, 3])]).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([.directoryName(try Sample.name("a"))]).isRFC5280Conformant)
    }
}

extension `IETF.RFC.5280.GeneralName+AlternativeName Tests` {
    @Test(
        .tags(.`section 4.2.1.6`, .`section 7.5`),
        arguments: [
            ("end.entity@example.com", true), ("a@[192.0.2.1]", true), ("example.com", false), ("a@", false),
            ("<a@example.com>", false), ("A <a@example.com>", false), ("a@example.com (comment)", false),
        ]
    )
    func `A mail address is a mailbox without a phrase, a comment or angle brackets`(address: String, conforms: Bool) throws {
        let name = IETF.RFC.`5280`.GeneralName.rfc822Name(try ISO.`8824`.`1`.IA5String(address))
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([name]).isRFC5280Conformant == conforms)
    }

    @Test(
        .tags(.`section 4.2.1.6`, .`section 7.2`),
        arguments: [
            ("host.example.com", true), ("*.example.com", true), ("xn--bcher-kva.example", true), ("3com.example", true),
            ("-a.example.com", false), ("a_b.example.com", false), ("a..example.com", false), ("a@example.com", false),
        ]
    )
    func `A DNS name is in the preferred name syntax or a wildcard before such a name`(host: String, conforms: Bool) throws {
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([try Sample.dns(host)]).isRFC5280Conformant == conforms)
    }

    @Test(
        .tags(.`section 4.2.1.6`),
        arguments: [
            ("http://example.com/a", true), ("ftp://192.0.2.1/a", true), ("http://[2001:db8::1]/", true), ("urn:a:b", true),
            ("http:", false), ("http:///a", false), ("http://a_b/", false), ("http://[v1.a]/", false), ("//example.com/a", false),
        ]
    )
    func `A URI has a part after its scheme and names the host of its authority`(uri: String, conforms: Bool) throws {
        #expect(IETF.RFC.`5280`.SubjectAlternativeName([try Sample.uri(uri)]).isRFC5280Conformant == conforms)
    }
}
