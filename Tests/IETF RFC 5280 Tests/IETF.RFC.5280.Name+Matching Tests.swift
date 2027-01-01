import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

private typealias Attribute = IETF.RFC.`5280`.AttributeTypeAndValue
private typealias Name = IETF.RFC.`5280`.Name
private typealias RDN = IETF.RFC.`5280`.RelativeDistinguishedName
private typealias GeneralName = IETF.RFC.`5280`.GeneralName

private let commonName: ISO.`8824`.`1`.ObjectIdentifier = [2, 5, 4, 3]

private func printable(_ text: String, type: ISO.`8824`.`1`.ObjectIdentifier = commonName) throws -> Attribute {
    Attribute(type: type, value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString(text)))
}

private func utf8(_ text: String, type: ISO.`8824`.`1`.ObjectIdentifier = commonName) throws -> Attribute {
    Attribute(type: type, value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String(text)))
}

private func ia5(_ text: String, type: ISO.`8824`.`1`.ObjectIdentifier) throws -> Attribute {
    Attribute(type: type, value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.IA5String(text)))
}

private func name(_ attributes: Attribute...) -> Name {
    Name(attributes.map { RDN([$0]) })
}

private func uri(_ text: String) throws -> GeneralName {
    .uniformResourceIdentifier(try ISO.`8824`.`1`.IA5String(text))
}

private func mailbox(_ text: String) throws -> GeneralName {
    .rfc822Name(try ISO.`8824`.`1`.IA5String(text))
}

private func smtpUTF8Mailbox(_ text: String) throws -> GeneralName {
    .otherName(
        IETF.RFC.`5280`.OtherName(
            typeID: [1, 3, 6, 1, 5, 5, 7, 8, 9],
            value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.UTF8String(text))
        )
    )
}

@Suite
struct `IETF.RFC.5280.Name+Matching Tests` {
    @Test(.tags(.`section 7.1`))
    func `Case, spaces and string type do not tell names apart`() throws {
        let issuer = name(try printable("Mid CA"))
        let subject = name(try utf8("MID  ca"))
        #expect(issuer != subject)
        #expect(issuer.matches(subject))
        #expect(!issuer.matches(name(try utf8("MidCA"))))
        #expect(try printable(" Mid CA ").matches(try utf8("mid ca")))
    }

    @Test(
        arguments: [
            ("", " ", true), (" ", "   ", true), ("", "a", false), ("a", "", false), ("a", "a ", true), (" a", "a", true),
            ("a b", "A  B  ", true), ("a b", "a", false), ("a", "a b", false), ("ab", "a b", false), ("[", "{", false), ("@", "`", false),
            ("a\tb", "a b", true), ("a\u{E9} b", "A\u{C9}  B", true), ("a\u{E9}", "ae", false), ("Z z", "z Z", true),
        ]
    )
    func `Case and spaces around and between words do not count, in ASCII and beyond`(own: String, other: String, matches: Bool) throws {
        #expect(try utf8(own).matches(try utf8(other)) == matches)
        #expect(try utf8(other).matches(try utf8(own)) == matches)
        #expect(RDN([try utf8(own)]).matches(RDN([try utf8(other)])) == matches)
        #expect(!RDN([try utf8(own)]).matches(RDN([try utf8(other, type: [2, 5, 4, 10])])))
    }

    @Test(.tags(.`section 7.1`))
    func `A soft hyphen counts as nothing and a no-break space as a space`() throws {
        #expect(try utf8("Mid\u{00AD}CA").matches(try utf8("MidCA")))
        #expect(try utf8("Mid\u{00A0}CA").matches(try utf8("Mid CA")))
    }

    @Test(.tags(.`section 7.1`))
    func `An accent written as one character or as a letter and a mark is the same`() throws {
        #expect(try utf8("Caf\u{00E9}").matches(try utf8("cafe\u{0301}")))
    }

    @Test(.tags(.`section 7.1`))
    func `A forbidden character matches only the same bytes`() throws {
        let forbidden = try utf8("a\u{E000}")
        #expect(forbidden.matches(try utf8("a\u{E000}")))
        #expect(!forbidden.matches(try utf8("A\u{E000}")))
        #expect(forbidden.relation(to: try utf8("A\u{E000}")) == .unclear)
    }

    @Test
    func `A relative name matches in any order of its attributes`() throws {
        let country = try printable("NL", type: [2, 5, 4, 6])
        let own = RDN([country, try printable("One"), try printable("Two")])
        #expect(own.matches(RDN([try utf8("two"), try utf8("one"), country])))
        #expect(!own.matches(RDN([try utf8("one"), try utf8("one"), country])))
        #expect(!own.matches(RDN([country])))
        #expect(!RDN([try utf8("one"), try utf8("one"), country]).matches(own))
    }

    @Test
    func `A name is within a base whose relative names it starts with`() throws {
        let base = name(try printable("Top"))
        let own = name(try utf8("TOP"), try utf8("Leaf"))
        #expect(own.isWithin(base))
        #expect(!base.isWithin(own))
        #expect(!own.matches(base))
        #expect(!name(try utf8("Leaf"), try utf8("Top")).isWithin(base))
    }

    @Test(.tags(.`section 4.1.2.6`, .`section 7.3`))
    func `Domain components and mail addresses compare without ASCII case only`() throws {
        let domainComponent: ISO.`8824`.`1`.ObjectIdentifier = [0, 9, 2342, 19_200_300, 100, 1, 25]
        let emailAddress: ISO.`8824`.`1`.ObjectIdentifier = [1, 2, 840, 113_549, 1, 9, 1]
        #expect(try ia5("Example", type: domainComponent).matches(try ia5("EXAMPLE", type: domainComponent)))
        #expect(!(try ia5("a  b", type: domainComponent).matches(try ia5("a b", type: domainComponent))))
        #expect(try ia5("subscriber@example.com", type: emailAddress).matches(try ia5("SUBSCRIBER@EXAMPLE.COM", type: emailAddress)))
    }

    @Test(.tags(.`section 7.2`))
    func `A DNS name compares without case over the whole name`() throws {
        let own = GeneralName.dNSName(ISO.`8824`.`1`.IA5String("Host.Example.COM"))
        #expect(own.matches(.dNSName(ISO.`8824`.`1`.IA5String("host.example.com"))))
        #expect(!own.matches(.dNSName(ISO.`8824`.`1`.IA5String("example.com"))))
        #expect(!own.matches(try uri("Host.Example.COM")))
    }

    @Test(.tags(.`section 7.5`))
    func `A mail address has an exact local part and a host without case`() throws {
        #expect(try mailbox("Root@Example.COM").matches(try mailbox("Root@example.com")))
        #expect(!(try mailbox("Root@example.com").matches(try mailbox("root@example.com"))))
        #expect(try smtpUTF8Mailbox("r\u{00F6}ot@Example.COM").matches(try smtpUTF8Mailbox("r\u{00F6}ot@example.com")))
        #expect(!(try smtpUTF8Mailbox("r\u{00F6}ot@example.com").matches(try smtpUTF8Mailbox("ro\u{0308}ot@example.com"))))
    }

    @Test(
        .tags(.`section 7.4`),
        arguments: [
            ("HTTP://Example.COM:80/a/./b/%7e", "http://example.com/a/b/~", true),
            ("ldap://a.example:389/o=x", "ldap://A.example/o=x", true),
            ("https://example.com", "https://example.com/", true),
            ("https://example.com/A", "https://example.com/a", false),
            ("urn:a:b", "URN:a:b", true),
            ("http://b%C3%BCcher.example/", "http://xn--bcher-kva.example/", true),
            ("http://me@B%C3%9Ccher.example:80/a?q=1", "http://me@xn--bcher-kva.example/a?q=1", true),
            ("http://b%C3%BCcher.example/", "http://bucher.example/", false),
            ("http://%E2%98%BA-.example/", "http://%E2%98%BA-.example/", true),
            ("http://%E2%98%BA-.example/", "http://xn--.example/", false),
            ("a/../b", "b", false),
        ]
    )
    func `A URI compares after its normalization`(own: String, other: String, matches: Bool) throws {
        #expect(try uri(own).matches(try uri(other)) == matches)
    }

    @Test(
        arguments: [
            ("http://b%C3%BCcher@b%C3%BCcher/", "http://b%C3%BCcher@xn--bcher-kva/", true),
            ("http://b%C3%BCcher/b%C3%BCcher?//b%C3%BCcher", "http://xn--bcher-kva/b%C3%BCcher?//b%C3%BCcher", true),
            ("http://@b%C3%BCcher.example/", "http://@xn--bcher-kva.example/", true),
            ("http://b%C3%BCcher.example:8080", "http://xn--bcher-kva.example:8080/", true),
            ("http://b%C3%BCcher.example:99999/", "http://xn--bcher-kva.example:99999/", true),
            ("http://me:pw@b%C3%BCcher.example:8080/", "http://xn--bcher-kva.example:8080/", false),
            ("HTTP://@/", "http://@/", true),
            ("HTTP://:80/", "http://:80/", true),
            ("FILE:///b%C3%BCcher", "file:///b%C3%BCcher", true),
            ("file:///b%C3%BCcher", "file:///xn--bcher-kva", false),
            ("urn://%C3%BC", "urn://xn--tda", true),
        ]
    )
    func `A host in percent encoding compares as its A-labels wherever it stands`(own: String, other: String, matches: Bool) throws {
        #expect(try uri(own).matches(try uri(other)) == matches)
    }

    @Test
    func `A directory name compares as a name and another form by its bytes`() throws {
        let own = GeneralName.directoryName(name(try printable("Mid CA")))
        #expect(own.matches(.directoryName(name(try utf8("mid ca")))))
        #expect(GeneralName.registeredID([1, 2, 3]).matches(.registeredID([1, 2, 3])))
        #expect(!GeneralName.registeredID([1, 2, 3]).matches(.registeredID([1, 2, 4])))
    }

    @Test(.tags(.`section 4.2.1.13`))
    func `A name relative to the CRL issuer is appended to its name`() throws {
        let certificateIssuer = name(try printable("Certificate Issuer"))
        let crlIssuer = name(try printable("CRL Issuer"))
        let fragment = RDN([try printable("CRL 1")])
        var point = IETF.RFC.`5280`.DistributionPoint(distributionPoint: .nameRelativeToCRLIssuer(fragment))
        #expect(
            try point.fullName(certificateIssuer: certificateIssuer)
                == [.directoryName(Name(certificateIssuer.rdnSequence + [fragment]))]
        )
        point.cRLIssuer = [.directoryName(crlIssuer)]
        #expect(try point.fullName(certificateIssuer: certificateIssuer) == [.directoryName(Name(crlIssuer.rdnSequence + [fragment]))])
        point.cRLIssuer = [.directoryName(crlIssuer), .directoryName(certificateIssuer)]
        #expect(throws: IETF.RFC.`5280`.DistributionPoint.Error.severalCRLIssuers) {
            try point.fullName(certificateIssuer: certificateIssuer)
        }
        point.cRLIssuer = [try uri("http://example.com/")]
        #expect(throws: IETF.RFC.`5280`.DistributionPoint.Error.crlIssuerNotDirectoryName) {
            try point.fullName(certificateIssuer: certificateIssuer)
        }
    }

    @Test
    func `A distribution point states its full name or none`() throws {
        let issuer = name(try printable("Issuer"))
        let names = [try uri("http://example.com/crl")]
        let stated = IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName(names))
        #expect(try stated.fullName(certificateIssuer: issuer) == names)
        let omitted = IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [.directoryName(issuer)])
        #expect(try omitted.fullName(certificateIssuer: issuer) == nil)
    }
}

extension `IETF.RFC.5280.Name+Matching Tests` {
    @Test
    func `Names without a mailbox or a readable URI match by their bytes`() throws {
        func other(_ type: ISO.`8824`.`1`.ObjectIdentifier, _ value: some ISO.`8825`.`1`.DER.Serializable) throws -> IETF.RFC.`5280`.GeneralName {
            .otherName(IETF.RFC.`5280`.OtherName(typeID: type, value: try ISO.`8825`.`1`.`Any`(erasing: value)))
        }
        #expect(try other([1, 2, 3], ISO.`8824`.`1`.UTF8String("a")).matches(other([1, 2, 3], ISO.`8824`.`1`.UTF8String("a"))))
        #expect(try !other([1, 2, 3], ISO.`8824`.`1`.UTF8String("a")).matches(other([1, 2, 3], ISO.`8824`.`1`.UTF8String("A"))))
        #expect(try !other([1, 2, 3], ISO.`8824`.`1`.UTF8String("a")).matches(other([1, 2, 4], ISO.`8824`.`1`.UTF8String("a"))))
        let mailbox = IETF.RFC.`5280`.OtherName.smtpUTF8Mailbox
        #expect(try other(mailbox, ISO.`8824`.`1`.UTF8String("é@EXAMPLE.com")).matches(other(mailbox, ISO.`8824`.`1`.UTF8String("é@example.com"))))
        #expect(try !other(mailbox, ISO.`8824`.`1`.Null()).matches(other(mailbox, ISO.`8824`.`1`.UTF8String("a"))))
        #expect(IETF.RFC.`5280`.GeneralName.rfc822Name("host").matches(.rfc822Name("host")))
        #expect(!IETF.RFC.`5280`.GeneralName.rfc822Name("host").matches(.rfc822Name("HOST")))
        #expect(!IETF.RFC.`5280`.GeneralName.uniformResourceIdentifier("http://[").matches(.uniformResourceIdentifier("http://a/")))
    }

    @Test
    func `A mail address outside ASCII compares without case and keeps its spaces`() throws {
        func mail(_ text: String) throws -> IETF.RFC.`5280`.AttributeTypeAndValue {
            try Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.emailAddress, ISO.`8824`.`1`.UTF8String(text))
        }
        #expect(try mail("É@example.com").matches(mail("é@EXAMPLE.com")))
        #expect(try !mail("é  b@example.com").matches(mail("é b@example.com")))
    }
}

extension `IETF.RFC.5280.Name+Matching Tests` {
    @Test
    func `A letter outside ASCII matches the ASCII letter it folds to, on either side`() throws {
        let (long, plain) = try (Sample.name("ſ"), Sample.name("s"))
        #expect(long.matches(plain))
        #expect(plain.matches(long))
    }
}
