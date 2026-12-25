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
    @Test
    func `The CRL of Appendix C revokes the certificate of Appendix C for keyCompromise`() throws {
        #expect(try exampleStatus(at: try moment(2005, 2, 5)) == .revoked(.keyCompromise))
    }

    @Test
    func `A CRL past its next update does not count`() throws {
        let crl = try IETF.RFC.`5280`.CertificateList(derEncoded: AppendixC.revocationList)
        #expect(crl.isCurrent(at: try moment(2005, 2, 5)))
        #expect(!crl.isCurrent(at: try moment(2005, 2, 7)))
        #expect(try exampleStatus(at: try moment(2005, 2, 7)) == .undetermined)
    }

    @Test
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

    @Test
    func `A CRL for CA certificates only does not cover an end entity`() throws {
        let scoped = try sample([try IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsCACerts: true).makeExtension()])
        #expect(scoped.reasons(for: try leaf(), in: IETF.RFC.`5280`.DistributionPoint()) == nil)
    }

    @Test
    func `A version 3 CRL issuer needs keyUsage with cRLSign`() throws {
        #expect(try certificate("GoodCACert").permitsRevocationListSigning)
        #expect(try !certificate("keyUsageNotCriticalcRLSignFalseCACert").permitsRevocationListSigning)
        #expect(try !leaf().permitsRevocationListSigning)
    }

    @Test
    func `A CRL with a critical extension that is not processed is not used`() throws {
        let unknown = IETF.RFC.`5280`.Extension(extnID: [1, 2, 3], critical: true, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x05, 0x00]))
        var marked = try entry(5)
        marked.crlEntryExtensions = [unknown]
        #expect(try sample([try number(1)]).isProcessable)
        #expect(try !sample([unknown]).isProcessable)
        #expect(try !sample(entries: [marked]).isProcessable)
    }

    @Test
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

    @Test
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

    @Test
    func `The point of the certificate issuer names it`() throws {
        let point = try IETF.RFC.`5280`.DistributionPoint(certificateIssuerOf: try leaf())
        #expect(point == IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName([.directoryName(try Sample.name("Issuer"))])))
    }

    @Test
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

    @Test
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
    @Test
    func `CRL numbers compare by value`() {
        #expect(IETF.RFC.`5280`.CRLNumber(UInt64(255)) < IETF.RFC.`5280`.CRLNumber(UInt64(256)))
        #expect(!(IETF.RFC.`5280`.CRLNumber(bytes: [0x00, 0x80]) < IETF.RFC.`5280`.CRLNumber(bytes: [0x7F])))
    }

    @Test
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
    @Test(arguments: PKITS.Revocation.basicCases)
    func `The basic revocation cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(arguments: PKITS.Revocation.selfIssuedCases)
    func `The self issued cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(arguments: PKITS.Revocation.keyUsageCases)
    func `The key usage cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(arguments: PKITS.Revocation.distributionPointCases)
    func `The distribution point cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }

    @Test(arguments: PKITS.Revocation.deltaCases)
    func `The delta CRL cases of PKITS hold`(test: PKITS.Case) throws {
        let found = try failure(test)
        #expect((found == nil) == test.isValid, "\(String(describing: found))")
    }
}
