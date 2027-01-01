import IETF_RFC_8017
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Revocation Tests` {}

extension `IETF.RFC.5280.Revocation Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

private func verifies(
    _ bytes: [UInt8],
    _ algorithm: IETF.RFC.`5280`.AlgorithmIdentifier,
    _ signature: ISO.`8824`.`1`.BitString,
    _ key: IETF.RFC.`5280`.SubjectPublicKeyInfo
) -> Bool {
    guard algorithm.algorithm == IETF.RFC.`8017`.Identifier.sha256WithRSAEncryption else { return false }
    do throws(ISO.`8824`.`1`.Error) {
        let rsa = try IETF.RFC.`8017`.Key(derEncoded: Array(key.subjectPublicKey.bytes))
        return IETF.RFC.`8017`.RSASSA.PKCS1(.sha256).verify(Array(signature.bytes), for: bytes, key: rsa)
    } catch {
        return false
    }
}

private func certificateSignature(
    _ certificate: IETF.RFC.`5280`.Certificate,
    _ key: IETF.RFC.`5280`.SubjectPublicKeyInfo
) -> Bool {
    verifies(certificate.tbsCertificateBytes, certificate.signatureAlgorithm, certificate.signatureValue, key)
}

private func listSignature(_ list: IETF.RFC.`5280`.CertificateList, _ key: IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool {
    verifies(list.tbsCertListBytes, list.signatureAlgorithm, list.signatureValue, key)
}

private func certificate(_ name: String) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Certificate {
    try IETF.RFC.`5280`.Certificate(derEncoded: PKITS.bytes(of: name))
}

private func list(_ name: String) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.CertificateList {
    try IETF.RFC.`5280`.CertificateList(derEncoded: PKITS.bytes(of: name))
}

private func moment(_ year: Int, _ month: Int, _ day: Int) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Time {
    try IETF.RFC.`5280`.Time(
        ISO.`8824`.`1`.GeneralizedTime(year: year, month: month, day: day, hours: 13, minutes: 0, seconds: 0, fractionalSeconds: 0)
    )
}

private func revocation() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Revocation {
    var lists: [IETF.RFC.`5280`.CertificateList] = []
    for name in PKITS.Revocation.lists.keys.sorted() {
        lists.append(try list(name))
    }
    var certificates: [IETF.RFC.`5280`.Certificate] = []
    for name in PKITS.Revocation.certificateNames where name != "TrustAnchorRootCertificate" {
        certificates.append(try certificate(name))
    }
    return IETF.RFC.`5280`.Revocation(lists: lists, certificates: certificates)
}

private func failure(_ test: PKITS.Case) throws -> IETF.RFC.`5280`.Path.Error? {
    let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate("TrustAnchorRootCertificate")))
    let time = try moment(2026, 1, 1)
    let revocation = try revocation()
    var certificates: [IETF.RFC.`5280`.Certificate] = []
    for name in test.path {
        certificates.append(try certificate(name))
    }
    do throws(IETF.RFC.`5280`.Path.Error) {
        try IETF.RFC.`5280`.Path(certificates).validate(
            from: anchor,
            at: time,
            revocation: { certificate, _ in
                revocation.status(
                    of: certificate,
                    from: anchor,
                    at: time,
                    verifying: certificateSignature,
                    verifyingList: listSignature
                )
            },
            verifying: certificateSignature
        )
        return nil
    } catch {
        return error
    }
}

private func exampleStatus(at time: IETF.RFC.`5280`.Time) throws -> IETF.RFC.`5280`.Revocation.Status {
    let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try IETF.RFC.`5280`.Certificate(derEncoded: AppendixC.selfSignedCertificate)))
    let revocation = IETF.RFC.`5280`.Revocation(lists: [try IETF.RFC.`5280`.CertificateList(derEncoded: AppendixC.revocationList)])
    return revocation.status(
        of: try IETF.RFC.`5280`.Certificate(derEncoded: AppendixC.rsaCertificate),
        from: anchor,
        at: time,
        verifying: { _, _ in true },
        verifyingList: { _, _ in true }
    )
}

private func entry(
    _ serialNumber: UInt64,
    reason: IETF.RFC.`5280`.CRLReason? = nil,
    issuer: String? = nil
) throws -> IETF.RFC.`5280`.TBSCertList.RevokedCertificate {
    var extensions: [IETF.RFC.`5280`.Extension] = []
    if let issuer {
        extensions.append(try IETF.RFC.`5280`.CertificateIssuer([.directoryName(try Sample.name(issuer))]).makeExtension())
    }
    if let reason {
        extensions.append(try reason.makeExtension())
    }
    return IETF.RFC.`5280`.TBSCertList.RevokedCertificate(
        userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber(serialNumber),
        revocationDate: try Sample.time(2026),
        crlEntryExtensions: extensions
    )
}

private func sample(
    _ extensions: [IETF.RFC.`5280`.Extension] = [],
    entries: [IETF.RFC.`5280`.TBSCertList.RevokedCertificate] = [],
    issued: Int = 2026,
    signature: UInt8 = 0x00
) throws -> IETF.RFC.`5280`.CertificateList {
    try IETF.RFC.`5280`.CertificateList(
        tbsCertList: IETF.RFC.`5280`.TBSCertList(
            version: .v2,
            signature: Sample.algorithm,
            issuer: try Sample.name("Issuer"),
            thisUpdate: try Sample.time(issued),
            nextUpdate: try Sample.time(2027),
            revokedCertificates: entries,
            crlExtensions: extensions
        ),
        signatureAlgorithm: Sample.algorithm,
        signatureValue: try ISO.`8824`.`1`.BitString(bytes: [signature])
    )
}

private func number(_ value: UInt64) throws -> IETF.RFC.`5280`.Extension {
    try IETF.RFC.`5280`.CRLNumber(value).makeExtension()
}

private func base(_ value: UInt64) throws -> IETF.RFC.`5280`.Extension {
    try IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: IETF.RFC.`5280`.CRLNumber(value)).makeExtension()
}

private func leaf() throws -> IETF.RFC.`5280`.Certificate {
    try IETF.RFC.`5280`.Certificate(
        tbsCertificate: try Sample.certificate([]),
        signatureAlgorithm: Sample.algorithm,
        signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
    )
}

extension `IETF.RFC.5280.Revocation Tests`.Test.Unit {
    @Test(.tags(.`section 5`, .`section 5.1.1.3`, .`section 6.3`, .`section 6.3.1`, .`section 6.3.3`, .`section C`))
    func `The CRL of Appendix C revokes the certificate of Appendix C for keyCompromise`() throws {
        #expect(try exampleStatus(at: try moment(2005, 2, 5)) == .revoked(.keyCompromise))
    }

    @Test(.tags(.`section 5.1.2.5`, .`section 6.3`, .`section 6.3.2`, .`section 6.3.3`))
    func `A CRL past its next update does not count`() throws {
        let crl = try IETF.RFC.`5280`.CertificateList(derEncoded: AppendixC.revocationList)
        #expect(crl.isCurrent(at: try moment(2005, 2, 5)))
        #expect(!crl.isCurrent(at: try moment(2005, 2, 7)))
        #expect(try exampleStatus(at: try moment(2005, 2, 7)) == .undetermined)
    }

    @Test(.tags(.`section 6.3`, .`section 6.3.2`, .`section 6.3.3`))
    func `The reasons of a distribution point and of the CRL's scope are intersected`() throws {
        var some = IETF.RFC.`5280`.ReasonFlags()
        some.keyCompromise = true
        some.superseded = true
        var wanted = IETF.RFC.`5280`.ReasonFlags()
        wanted.keyCompromise = true
        let scoped = try sample([try IETF.RFC.`5280`.IssuingDistributionPoint(onlySomeReasons: some).makeExtension()])
        #expect(scoped.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == some)
        #expect(scoped.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint(reasons: wanted)) == wanted)
        #expect(try sample().reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == .all)
    }

    @Test(.tags(.`section 5.2.5`, .`section 6.3`, .`section 6.3.3`))
    func `A CRL for CA certificates only does not cover an end entity`() throws {
        let scoped = try sample([try IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsCACerts: true).makeExtension()])
        #expect(scoped.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == nil)
    }

    @Test(.tags(.`section 4.2.1.3`, .`section 6.3`, .`section 6.3.3`))
    func `A version 3 CRL issuer needs keyUsage with cRLSign`() throws {
        #expect(try certificate("GoodCACert").permitsRevocationListSigning)
        #expect(try !certificate("keyUsageNotCriticalcRLSignFalseCACert").permitsRevocationListSigning)
        #expect(try !leaf().permitsRevocationListSigning)
    }

    @Test(.tags(.`section 5.2`))
    func `A CRL with a critical extension that is not processed is not used`() throws {
        let unknown = IETF.RFC.`5280`.Extension(extnID: [1, 2, 3], critical: true, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x05, 0x00]))
        var marked = try entry(5)
        marked.crlEntryExtensions = [unknown]
        #expect(try sample([try number(1)]).isProcessable)
        #expect(try !sample([unknown]).isProcessable)
        #expect(try !sample(entries: [marked]).isProcessable)
    }

    @Test(.tags(.`section 5.3.3`))
    func `The certificate issuer of an entry carries over to the entries after it`() throws {
        let indirect = try sample(
            [try IETF.RFC.`5280`.IssuingDistributionPoint(indirectCRL: true).makeExtension()],
            entries: [try entry(1), try entry(2, issuer: "Other"), try entry(5, reason: .superseded)]
        )
        let direct = try sample(entries: [try entry(5, reason: .superseded)])
        #expect(try indirect.reason(for: leaf()) == nil)
        #expect(try direct.reason(for: leaf()) == .superseded)
        #expect(try sample(entries: [entry(5)]).reason(for: leaf()) == .unspecified)
    }

    @Test(.tags(.`section 5.2.4`, .`section 6.3`, .`section 6.3.3`))
    func `A delta CRL combines with a complete CRL between its base number and its own`() throws {
        let delta = try sample([try number(7), try base(4)])
        #expect(try sample([try number(4)]).isCombinable(withDelta: delta))
        #expect(try sample([try number(6)]).isCombinable(withDelta: delta))
        #expect(try !sample([try number(3)]).isCombinable(withDelta: delta))
        #expect(try !sample([try number(7)]).isCombinable(withDelta: delta))
        #expect(delta.isDelta)
    }

    @Test
    func `A revoked CRL signer cannot clear itself with a CRL of its own`() throws {
        var tbs = try Sample.certificate([try Sample.usage(\.cRLSign)], subject: try Sample.name("Issuer"))
        let anchor = IETF.RFC.`5280`.TrustAnchor(name: tbs.issuer, subjectPublicKeyInfo: tbs.subjectPublicKeyInfo)
        tbs.subjectPublicKeyInfo.subjectPublicKey = try ISO.`8824`.`1`.BitString(bytes: [0x05])
        let signer = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: tbs,
            signatureAlgorithm: Sample.algorithm,
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
        )
        let revocation = IETF.RFC.`5280`.Revocation(
            lists: [
                try sample(entries: [try entry(5)], issued: 2025, signature: 0x04),
                try sample(issued: 2026, signature: 0x05),
            ],
            certificates: [signer]
        )
        let status = revocation.status(
            of: signer,
            from: anchor,
            at: try moment(2026, 6, 1),
            verifying: { _, _ in true },
            verifyingList: { list, key in list.signatureValue.bytes == key.subjectPublicKey.bytes }
        )
        #expect(status == .revoked(.unspecified))
    }

    @Test(.tags(.`section 6.3`, .`section 6.3.3`))
    func `The point of the certificate issuer names it`() throws {
        let point = try IETF.RFC.`5280`.DistributionPoint(certificateIssuerOf: try leaf())
        #expect(point == IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName([.directoryName(try Sample.name("Issuer"))])))
    }

    @Test(.tags(.`section 6.3`, .`section 6.3.3`))
    func `The point of the certificate issuer also names its alternative names`() throws {
        let location = try Sample.uri("http://example.com/ca")
        let alternative = try IETF.RFC.`5280`.IssuerAlternativeName([location]).makeExtension()
        let certificate = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: try Sample.certificate([alternative]),
            signatureAlgorithm: Sample.algorithm,
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
        )
        let point = try IETF.RFC.`5280`.DistributionPoint(certificateIssuerOf: certificate)
        let names: [IETF.RFC.`5280`.GeneralName] = [.directoryName(try Sample.name("Issuer")), location]
        #expect(point == IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName(names)))
    }

    @Test(.tags(.`section 6.1.3`))
    func `A path is refused at a certificate that the check finds revoked or cannot decide`() throws {
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate("TrustAnchorRootCertificate")))
        let path = IETF.RFC.`5280`.Path([try certificate("GoodCACert")])
        let time = try moment(2026, 1, 1)
        #expect(throws: IETF.RFC.`5280`.Path.Error.revoked(certificate: 0, reason: .superseded)) {
            try path.validate(from: anchor, at: time, revocation: { _, _ in .revoked(.superseded) }, verifying: { _, _ in true })
        }
        #expect(throws: IETF.RFC.`5280`.Path.Error.revocationUndetermined(certificate: 0)) {
            try path.validate(from: anchor, at: time, revocation: { _, _ in .undetermined }, verifying: { _, _ in true })
        }
    }
}

extension `IETF.RFC.5280.Revocation Tests`.Test.`Edge Case` {
    @Test(.tags(.`section 5.2.3`))
    func `CRL numbers compare by value`() {
        #expect(IETF.RFC.`5280`.CRLNumber(UInt64(255)) < IETF.RFC.`5280`.CRLNumber(UInt64(256)))
        #expect(!(IETF.RFC.`5280`.CRLNumber(bytes: [0x00, 0x80]) < IETF.RFC.`5280`.CRLNumber(bytes: [0x7F])))
    }

    @Test(.tags(.`section 6.3.2`))
    func `All reasons are the eight that a CRL can cover`() {
        var all = IETF.RFC.`5280`.ReasonFlags.all
        #expect(!all.unused)
        #expect(all.aACompromise)
        all.aACompromise = false
        #expect(!IETF.RFC.`5280`.ReasonFlags.all.isSubset(of: all))
        #expect(all.union(.all) == .all)
        #expect(all.intersection(.all) == all)
    }
}

extension `IETF.RFC.5280.Revocation Tests`.Test.Integration {
    @Test(.tags(.`section 5`, .`section 5.1.1.3`, .`section 6.3`, .`section 6.3.3`), arguments: PKITS.Revocation.basicCases)
    func `The basic revocation cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(.tags(.`section 6.3`, .`section 6.3.3`), arguments: PKITS.Revocation.selfIssuedCases)
    func `The self issued cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(.tags(.`section 6.3`, .`section 6.3.3`), arguments: PKITS.Revocation.keyUsageCases)
    func `The key usage cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(.tags(.`section 6.3`, .`section 6.3.3`), arguments: PKITS.Revocation.distributionPointCases)
    func `The distribution point cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(.tags(.`section 5.2.4`, .`section 6.3`, .`section 6.3.3`), arguments: PKITS.Revocation.deltaCases)
    func `The delta CRL cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }
}

extension `IETF.RFC.5280.Revocation Tests`.Test.`Edge Case` {
    private static let unreadable = ISO.`8824`.`1`.OctetString(contentBytes: [0x05, 0x00])

    private static func broken(_ identifier: ISO.`8824`.`1`.ObjectIdentifier) -> IETF.RFC.`5280`.Extension {
        IETF.RFC.`5280`.Extension(extnID: identifier, critical: false, extnValue: Self.unreadable)
    }

    private static func certificate(
        _ extensions: [IETF.RFC.`5280`.Extension],
        version: IETF.RFC.`5280`.Certificate.Version = .v3
    ) throws -> IETF.RFC.`5280`.Certificate {
        var tbs = try Sample.certificate(extensions)
        tbs.version = version
        return try IETF.RFC.`5280`.Certificate(
            tbsCertificate: tbs,
            signatureAlgorithm: Sample.algorithm,
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
        )
    }

    @Test(.tags(.`section 5.1.2.5`))
    func `A CRL without a next update is never current`() throws {
        var tbs = try sample().tbsCertList
        #expect(try sample().isCurrent(at: Sample.time(2027)))
        tbs.nextUpdate = nil
        let list = try IETF.RFC.`5280`.CertificateList(
            tbsCertList: tbs,
            signatureAlgorithm: Sample.algorithm,
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
        )
        #expect(try !list.isCurrent(at: Sample.time(2020)))
    }

    @Test(.tags(.`section 5.2.5`))
    func `The scope of a CRL is the certificates and the distribution point it states`() throws {
        let authority = try Self.certificate([IETF.RFC.`5280`.BasicConstraints(isCA: true).makeExtension()])
        let users = try sample([IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsUserCerts: true).makeExtension()])
        #expect(users.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == .all)
        #expect(users.reasons(for: authority, in: IETF.RFC.`5280`.DistributionPoint()) == nil)
        let authorities = try sample([IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsCACerts: true).makeExtension()])
        #expect(authorities.reasons(for: authority, in: IETF.RFC.`5280`.DistributionPoint()) == .all)
        let attributes = try sample([IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsAttributeCerts: true).makeExtension()])
        #expect(attributes.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == nil)
        let unreadable = try sample([Self.broken(IETF.RFC.`5280`.Extension.ID.issuingDistributionPoint)])
        #expect(unreadable.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == nil)

        let location = IETF.RFC.`5280`.DistributionPoint.Name.fullName([.uniformResourceIdentifier("http://example.com/a")])
        let other = IETF.RFC.`5280`.DistributionPoint.Name.fullName([.uniformResourceIdentifier("http://example.com/b")])
        let named = try sample([IETF.RFC.`5280`.IssuingDistributionPoint(distributionPoint: location).makeExtension()])
        #expect(named.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint(distributionPoint: location)) == .all)
        #expect(named.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint(distributionPoint: other)) == nil)
        #expect(named.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == nil)
    }

    @Test
    func `A point without a location is named by its CRL issuer, and one relative to two issuers has no name`() throws {
        let issuer = IETF.RFC.`5280`.GeneralName.directoryName(try Sample.name("Issuer"))
        let indirect = try sample([
            IETF.RFC.`5280`.IssuingDistributionPoint(distributionPoint: .fullName([issuer]), indirectCRL: true).makeExtension()
        ])
        #expect(indirect.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [issuer])) == .all)
        #expect(try sample().reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [issuer])) == nil)
        let relative = IETF.RFC.`5280`.DistributionPoint(
            distributionPoint: .nameRelativeToCRLIssuer(try #require(Sample.name("a").rdnSequence.first)),
            cRLIssuer: [issuer, .directoryName(try Sample.name("Other"))]
        )
        #expect(indirect.reasons(for: try leaf(), in: relative) == nil)
    }

    @Test(.tags(.`section 5.2`, .`section 5.3`))
    func `A CRL is processable when each of its extensions can be read and stands once`() throws {
        let names = IETF.RFC.`5280`.IssuerAlternativeName([.dNSName("example.com")])
        let access = IETF.RFC.`5280`.AuthorityInformationAccess([
            IETF.RFC.`5280`.AccessDescription(accessMethod: IETF.RFC.`5280`.AccessDescription.ID.caIssuers, accessLocation: .dNSName("example.com"))
        ])
        let invalidity = IETF.RFC.`5280`.InvalidityDate(
            date: try ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        )
        func revoked(_ extensions: [IETF.RFC.`5280`.Extension]) throws -> IETF.RFC.`5280`.TBSCertList.RevokedCertificate {
            var entry = try entry(1)
            entry.crlEntryExtensions = extensions
            return entry
        }
        #expect(try sample([names.makeExtension(), access.makeExtension()], entries: [revoked([invalidity.makeExtension()])]).isProcessable)
        #expect(try !sample([number(1), number(1)]).isProcessable)
        typealias ID = IETF.RFC.`5280`.Extension.ID
        for identifier in [
            ID.authorityKeyIdentifier, ID.cRLNumber, ID.deltaCRLIndicator, ID.issuingDistributionPoint,
            ID.issuerAlternativeName, ID.freshestCRL, ID.authorityInformationAccess,
        ] {
            #expect(try !sample([Self.broken(identifier)]).isProcessable, "\(identifier)")
        }
        for identifier in [ID.reasonCode, ID.invalidityDate, ID.certificateIssuer] {
            #expect(try !sample(entries: [revoked([Self.broken(identifier)])]).isProcessable, "\(identifier)")
        }
        let reason = try IETF.RFC.`5280`.CRLReason.superseded.makeExtension()
        #expect(try !sample(entries: [revoked([reason, reason])]).isProcessable)
        let unknown = IETF.RFC.`5280`.Extension(extnID: [1, 2, 3], critical: false, extnValue: Self.unreadable)
        #expect(try sample([unknown], entries: [revoked([unknown])]).isProcessable)
        var critical = unknown
        critical.critical = true
        #expect(try !sample(entries: [revoked([critical])]).isProcessable)
    }

    @Test
    func `Only an indirect CRL names a certificate issuer in an entry`() throws {
        let entries = [try entry(1, issuer: "Other")]
        #expect(try !sample(entries: entries).isProcessable)
        #expect(try sample([IETF.RFC.`5280`.IssuingDistributionPoint(indirectCRL: true).makeExtension()], entries: entries).isProcessable)
    }

    @Test(.tags(.`section 5.2.4`))
    func `A delta CRL without a number or with an unreadable one does not combine`() throws {
        let complete = try sample([number(5)])
        #expect(try complete.isCombinable(withDelta: sample([number(6), base(5)])))
        #expect(try !complete.isCombinable(withDelta: sample([base(5)])))
        #expect(try !sample().isCombinable(withDelta: sample([number(6), base(5)])))
        #expect(try !complete.isCombinable(withDelta: sample([number(6), Self.broken(IETF.RFC.`5280`.Extension.ID.deltaCRLIndicator)])))
        #expect(try !complete.isCombinable(withDelta: sample([number(6), base(5), Sample.authorityKey()])))
    }

    @Test
    func `An unreadable extension of a certificate permits nothing`() throws {
        #expect(try Self.certificate([], version: .v1).permitsRevocationListSigning)
        #expect(try !Self.certificate([]).permitsRevocationListSigning)
        #expect(try !Self.certificate([Self.broken(IETF.RFC.`5280`.Extension.ID.keyUsage)]).permitsRevocationListSigning)
        #expect(try !Self.certificate([Self.broken(IETF.RFC.`5280`.Extension.ID.cRLDistributionPoints)]).namesItselfAsIssuerOfItsList)
        #expect(try !Self.certificate([]).namesItselfAsIssuerOfItsList)
    }

    @Test(.tags(.`section 6.3.1`, .`section 6.3.2`))
    func `One CRL for all reasons decides, and unreadable distribution points or ignored deltas leave it`() throws {
        let anchor = IETF.RFC.`5280`.TrustAnchor(
            name: try Sample.name("Issuer"),
            subjectPublicKeyInfo: try leaf().tbsCertificate.subjectPublicKeyInfo
        )
        func status(
            _ certificate: IETF.RFC.`5280`.Certificate,
            _ lists: [IETF.RFC.`5280`.CertificateList],
            _ deltas: IETF.RFC.`5280`.Revocation.Deltas = .applied
        ) throws -> IETF.RFC.`5280`.Revocation.Status {
            IETF.RFC.`5280`.Revocation(lists: lists, deltas: deltas).status(
                of: certificate,
                from: anchor,
                at: try Sample.time(2027),
                verifying: { _, _ in true },
                verifyingList: { _, _ in true }
            )
        }
        let complete = try sample([number(5)])
        #expect(try status(leaf(), [complete]) == .unrevoked)
        #expect(try status(leaf(), []) == .undetermined)
        #expect(try status(Self.certificate([Self.broken(IETF.RFC.`5280`.Extension.ID.cRLDistributionPoints)]), [complete]) == .undetermined)
        let delta = try sample([number(6), base(5)], entries: [entry(5, reason: .keyCompromise)])
        #expect(try status(leaf(), [complete, delta]) == .revoked(.keyCompromise))
        #expect(try status(leaf(), [complete, delta], .ignored) == .unrevoked)
    }
}

extension `IETF.RFC.5280.Revocation Tests`.Test.Unit {
    @Test(.tags(.`section C`))
    func `The certificates of Appendix C form a path`() throws {
        let root = try IETF.RFC.`5280`.Certificate(derEncoded: AppendixC.selfSignedCertificate)
        let end = try IETF.RFC.`5280`.Certificate(derEncoded: AppendixC.rsaCertificate)
        let key = root.tbsCertificate.subjectPublicKeyInfo
        let output = try IETF.RFC.`5280`.Path([end]).validate(
            from: try #require(IETF.RFC.`5280`.TrustAnchor(root)),
            at: try moment(2005, 2, 5),
            verifying: { $0 == end && $1 == key }
        )
        #expect(output.subjectPublicKeyInfo == end.tbsCertificate.subjectPublicKeyInfo)
    }

    @Test(.tags(.`section 5.2`, .`section 5.3`))
    func `A CRL with an unknown critical extension decides no status`() throws {
        let anchor = IETF.RFC.`5280`.TrustAnchor(
            name: try Sample.name("Issuer"),
            subjectPublicKeyInfo: try leaf().tbsCertificate.subjectPublicKeyInfo
        )
        func status(_ list: IETF.RFC.`5280`.CertificateList) throws -> IETF.RFC.`5280`.Revocation.Status {
            IETF.RFC.`5280`.Revocation(lists: [list]).status(
                of: try leaf(),
                from: anchor,
                at: try Sample.time(2027),
                verifying: { _, _ in true },
                verifyingList: { _, _ in true }
            )
        }
        let revoked = try entry(5, reason: .keyCompromise)
        #expect(try status(sample(entries: [revoked])) == .revoked(.keyCompromise))
        for (critical, expected) in [(true, .undetermined), (false, .revoked(.keyCompromise))] as [(Bool, IETF.RFC.`5280`.Revocation.Status)] {
            let unknown = IETF.RFC.`5280`.Extension(extnID: [1, 2, 3], critical: critical, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x05, 0x00]))
            var marked = revoked
            marked.crlEntryExtensions.append(unknown)
            #expect(try status(sample([unknown], entries: [revoked])) == expected)
            #expect(try status(sample(entries: [marked])) == expected)
        }
    }
}

extension `IETF.RFC.5280.Revocation Tests`.Test.Unit {
    private func status(_ extensions: [IETF.RFC.`5280`.Extension]) throws -> IETF.RFC.`5280`.Revocation.Status {
        let anchor = try #require(IETF.RFC.`5280`.TrustAnchor(try certificate("TrustAnchorRootCertificate")))
        let subject = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: Sample.certificate(extensions),
            signatureAlgorithm: Sample.algorithm,
            signatureValue: ISO.`8824`.`1`.BitString(bytes: [0x00])
        )
        return IETF.RFC.`5280`.Revocation(lists: []).status(
            of: subject,
            from: anchor,
            at: try moment(2026, 1, 1),
            verifying: { _, _ in true },
            verifyingList: { _, _ in true }
        )
    }

    @Test(.tags(.`section 6.1.3`))
    func `noRevAvail and ocsp-nocheck need no list, unless noRevAvail stands where it may not`() throws {
        #expect(try status([]) == .undetermined)
        #expect(try status([Sample.noRevAvail()]) == .unrevoked)
        #expect(try status([Sample.ocspNoCheck()]) == .unrevoked)
        for pointer in try Sample.revocationPointers() {
            #expect(try status([Sample.noRevAvail(), pointer]) == .undetermined, "\(pointer.extnID)")
        }
        let broken = IETF.RFC.`5280`.Extension(
            extnID: IETF.RFC.`5280`.Extension.ID.ocspNoCheck,
            critical: false,
            extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x01, 0x00])
        )
        #expect(try status([broken]) == .undetermined)
    }
}
