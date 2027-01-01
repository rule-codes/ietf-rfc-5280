import Cardinal
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.CertificateList Tests` {}

extension `IETF.RFC.5280.CertificateList Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
        @Suite struct Integration {}
    }
}

private let ecdsaWithSHA256 = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 2, 840, 10045, 4, 3, 2])

private func issuerName() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Name {
    IETF.RFC.`5280`.Name([
        IETF.RFC.`5280`.RelativeDistinguishedName([
            IETF.RFC.`5280`.AttributeTypeAndValue(
                type: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName,
                value: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("Test CA"))
            )
        ])
    ])
}

private func thisUpdate() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Time {
    try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 7, day: 24, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0))
}

private func nextUpdate() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Time {
    try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 8, day: 24, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0))
}

extension `IETF.RFC.5280.CertificateList Tests`.Test.Unit {

    @Test(.tags(.`section 5`, .`section 5.1`, .`section 5.1.1`, .`section 5.1.1.1`, .`section 5.1.2`, .`section 5.1.2.6`))
    func `A v1 CRL with no revocations round-trips and is not conformant`() throws {
        let list = IETF.RFC.`5280`.TBSCertList(
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate(),
            nextUpdate: try nextUpdate()
        )
        #expect(list.version == nil)
        #expect(list.minimumRequiredVersion == nil)
        #expect(!list.isRFC5280Conformant)
        #expect(try roundTrips(list))
    }

    @Test(.tags(.`section 5.1.2.6`))
    func `Revoked entries round-trip`() throws {
        let list = IETF.RFC.`5280`.TBSCertList(
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate(),
            revokedCertificates: [
                IETF.RFC.`5280`.TBSCertList.RevokedCertificate(
                    userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(0x1234)),
                    revocationDate: try thisUpdate()
                )
            ]
        )
        #expect(try roundTrips(list))
        let reparsed = try IETF.RFC.`5280`.TBSCertList(derEncoded: try derBytes(of: list))
        #expect(reparsed.revokedCertificates.count == 1)
        #expect(reparsed.nextUpdate == nil)
    }

    @Test
    func `Entry extensions require v2`() throws {
        let entry = IETF.RFC.`5280`.TBSCertList.RevokedCertificate(
            userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(7)),
            revocationDate: try thisUpdate(),
            crlEntryExtensions: [try IETF.RFC.`5280`.CRLReason.keyCompromise.makeExtension()]
        )
        let list = IETF.RFC.`5280`.TBSCertList(
            version: .v2,
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate(),
            revokedCertificates: [entry]
        )
        #expect(list.minimumRequiredVersion == .v2)
        #expect(try roundTrips(list))
    }

    @Test(.tags(.`section 5.1.2.1`, .`section 5.1.2.7`))
    func `CRL extensions require v2`() throws {
        let list = IETF.RFC.`5280`.TBSCertList(
            version: .v2,
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate(),
            crlExtensions: [try IETF.RFC.`5280`.CRLNumber(UInt64(3)).makeExtension()]
        )
        #expect(list.minimumRequiredVersion == .v2)
        #expect(try roundTrips(list))
    }

    @Test(.tags(.`section 5.3.1`, .`section A.2`))
    func `CRLReason encodes as an ENUMERATED`() throws {
        let fixture: [UInt8] = [0x0a, 0x01, 0x01]
        #expect(try derBytes(of: IETF.RFC.`5280`.CRLReason.keyCompromise) == fixture)
        #expect(try IETF.RFC.`5280`.CRLReason(derEncoded: fixture) == .keyCompromise)
        #expect(IETF.RFC.`5280`.CRLReason.keyCompromise.description == "keyCompromise")
    }
}

extension `IETF.RFC.5280.CertificateList Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 5.3.1`))
    func `Unassigned reason codes are preserved and reported`() throws {
        let unassigned = IETF.RFC.`5280`.CRLReason(rawValue: 7)
        #expect(!unassigned.isRFC5280Assigned)
        #expect(!unassigned.isRFC5280Conformant)
        #expect(unassigned.description == "CRLReason(rawValue: 7)")
        #expect(try roundTrips(unassigned))

        #expect(IETF.RFC.`5280`.CRLReason.unspecified.isRFC5280Assigned)
        #expect(!IETF.RFC.`5280`.CRLReason.unspecified.isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.CRLReason.removeFromCRL.isRFC5280Conformant)
    }

    @Test(.tags(.`section 5.1.2.1`))
    func `A v3 CRL version is reported non-conformant`() throws {
        let list = IETF.RFC.`5280`.TBSCertList(
            version: .v3,
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate()
        )
        #expect(!list.isRFC5280Conformant)
        #expect(try roundTrips(list))
    }

    @Test(.tags(.`section 5.1.2.1`))
    func `A version present without extensions is non-conformant`() throws {
        let list = IETF.RFC.`5280`.TBSCertList(
            version: .v2,
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate()
        )
        #expect(list.minimumRequiredVersion == nil)
        #expect(!list.isRFC5280Conformant)
    }

    @Test
    func `An implicitly tagged BOOLEAN DEFAULT encodes to the known bytes`() throws {
        let userCertsOnly = IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsUserCerts: true)
        let userCertsFixture: [UInt8] = [0x30, 0x03, 0x81, 0x01, 0xff]
        #expect(try derBytes(of: userCertsOnly) == userCertsFixture)
        #expect(try IETF.RFC.`5280`.IssuingDistributionPoint(derEncoded: userCertsFixture) == userCertsOnly)

        let indirect = IETF.RFC.`5280`.IssuingDistributionPoint(indirectCRL: true)
        let indirectFixture: [UInt8] = [0x30, 0x03, 0x84, 0x01, 0xff]
        #expect(try derBytes(of: indirect) == indirectFixture)
        #expect(try IETF.RFC.`5280`.IssuingDistributionPoint(derEncoded: indirectFixture) == indirect)

        let allDefault = IETF.RFC.`5280`.IssuingDistributionPoint()
        #expect(try derBytes(of: allDefault) == [0x30, 0x00])
        #expect(try IETF.RFC.`5280`.IssuingDistributionPoint(derEncoded: [0x30, 0x00]) == allDefault)

        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.IssuingDistributionPoint(derEncoded: [0x30, 0x03, 0x81, 0x01, 0x00])
        }
    }

    @Test(.tags(.`section 5.2.5`))
    func `Conflicting issuing distribution point scopes are reported`() throws {
        let conflicting = IETF.RFC.`5280`.IssuingDistributionPoint(
            onlyContainsUserCerts: true,
            onlyContainsCACerts: true
        )
        #expect(!conflicting.isRFC5280Conformant)
        #expect(try roundTrips(conflicting))

        let scoped = IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsUserCerts: true)
        #expect(scoped.isRFC5280Conformant)
        #expect(try roundTrips(scoped))

        #expect(try scoped.makeExtension().critical)
    }

    @Test(.tags(.`section 5.3.3`))
    func `A non-directory certificate issuer is reported`() throws {
        let conformant = IETF.RFC.`5280`.CertificateIssuer([
            .directoryName(try issuerName())
        ])
        #expect(conformant.isRFC5280Conformant)
        #expect(try conformant.makeExtension().critical)

        let nonConformant = IETF.RFC.`5280`.CertificateIssuer([
            .dNSName(ISO.`8824`.`1`.IA5String("ca.example.com"))
        ])
        #expect(!nonConformant.isRFC5280Conformant)
        #expect(try roundTrips(nonConformant))
    }
}

extension `IETF.RFC.5280.CertificateList Tests`.Test.Integration {

    @Test(.tags(.`section 5.1`, .`section 5.1.1`, .`section 5.1.1.1`, .`section 5.1.2`))
    func `A fully populated v2 CRL round-trips`() throws {
        let entry = IETF.RFC.`5280`.TBSCertList.RevokedCertificate(
            userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(0xDEAD)),
            revocationDate: try thisUpdate(),
            crlEntryExtensions: [
                try IETF.RFC.`5280`.CRLReason.cessationOfOperation.makeExtension(),
                try IETF.RFC.`5280`.InvalidityDate(
                    date: try ISO.`8824`.`1`.GeneralizedTime(
                        year: 2026,
                        month: 7,
                        day: 20,
                        hours: 12,
                        minutes: 0,
                        seconds: 0,
                        fractionalSeconds: 0
                    )
                ).makeExtension(),
                try IETF.RFC.`5280`.CertificateIssuer([.directoryName(try issuerName())]).makeExtension(),
            ]
        )

        let tbsCertList = IETF.RFC.`5280`.TBSCertList(
            version: .v2,
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate(),
            nextUpdate: try nextUpdate(),
            revokedCertificates: [entry],
            crlExtensions: [
                try IETF.RFC.`5280`.AuthorityKeyIdentifier(
                    keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x02])
                ).makeExtension(),
                try IETF.RFC.`5280`.CRLNumber(UInt64(42)).makeExtension(),
                try IETF.RFC.`5280`.IssuingDistributionPoint(
                    distributionPoint: .fullName([
                        .uniformResourceIdentifier(ISO.`8824`.`1`.IA5String("http://example.com/crl"))
                    ]),
                    onlyContainsUserCerts: true
                ).makeExtension(),
            ]
        )

        let list = try IETF.RFC.`5280`.CertificateList(
            tbsCertList: tbsCertList,
            signatureAlgorithm: ecdsaWithSHA256,
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x01, 0x02, 0x03, 0x04], paddingBits: 0)
        )

        #expect(try roundTrips(list))
        #expect(list.hasConsistentSignatureAlgorithm)
        #expect(list.tbsCertList.isRFC5280Conformant)

        let reparsed = try IETF.RFC.`5280`.CertificateList(derEncoded: try derBytes(of: list))
        let crlExtensions = Dictionary(
            uniqueKeysWithValues: reparsed.tbsCertList.crlExtensions.map { ($0.extnID, $0) }
        )
        let number = try IETF.RFC.`5280`.CRLNumber(try #require(crlExtensions[IETF.RFC.`5280`.Extension.ID.cRLNumber]))
        #expect(number == IETF.RFC.`5280`.CRLNumber(UInt64(42)))

        let entryExtensions = Dictionary(
            uniqueKeysWithValues: try #require(reparsed.tbsCertList.revokedCertificates.first)
                .crlEntryExtensions.map { ($0.extnID, $0) }
        )
        let reason = try IETF.RFC.`5280`.CRLReason(try #require(entryExtensions[IETF.RFC.`5280`.Extension.ID.reasonCode]))
        #expect(reason == .cessationOfOperation)
    }

    @Test(.tags(.`section 5.1.1.2`, .`section 5.1.2.2`))
    func `A signature algorithm mismatch is preserved and reported`() throws {
        let list = try IETF.RFC.`5280`.CertificateList(
            tbsCertList: IETF.RFC.`5280`.TBSCertList(
                signature: ecdsaWithSHA256,
                issuer: try issuerName(),
                thisUpdate: try thisUpdate()
            ),
            signatureAlgorithm: IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 2, 840, 10045, 4, 3, 3]),
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00], paddingBits: 0)
        )
        #expect(!list.hasConsistentSignatureAlgorithm)
        #expect(try roundTrips(list))
    }
}

extension `IETF.RFC.5280.CertificateList Tests`.Test.`Edge Case` {
    @Test(.tags(.`section 5.1`, .`section 5.1.1`, .`section 5.1.1.1`, .`section 5.1.2`))
    func `TBSCertList reads its fields in order and once`() throws {
        let list = IETF.RFC.`5280`.TBSCertList(
            signature: Sample.algorithm,
            issuer: try Sample.name("Issuer"),
            thisUpdate: try Sample.time(2026),
            nextUpdate: try Sample.time(2027)
        )
        let bytes = try derBytes(of: list)
        let next = try derBytes(of: try Sample.time(2027))
        var twice = bytes + next
        twice[1] += UInt8(next.count)
        #expect(throws: ISO.`8824`.`1`.Error.self) { _ = try IETF.RFC.`5280`.TBSCertList(derEncoded: twice) }
        var late = Array(bytes.dropLast(next.count)) + [0x30, 0x00] + next
        late[1] += 2
        #expect(throws: ISO.`8824`.`1`.Error.self) { _ = try IETF.RFC.`5280`.TBSCertList(derEncoded: late) }
    }
}

extension `IETF.RFC.5280.CertificateList Tests`.Test.`Edge Case` {
    @Test(.tags(.`section 5.3.1`))
    func `Every assigned reason code has its name of the RFC`() {
        let named: [(IETF.RFC.`5280`.CRLReason, String)] = [
            (.unspecified, "unspecified"),
            (.keyCompromise, "keyCompromise"),
            (.cACompromise, "cACompromise"),
            (.affiliationChanged, "affiliationChanged"),
            (.superseded, "superseded"),
            (.cessationOfOperation, "cessationOfOperation"),
            (.certificateHold, "certificateHold"),
            (.removeFromCRL, "removeFromCRL"),
            (.privilegeWithdrawn, "privilegeWithdrawn"),
            (.aACompromise, "aACompromise"),
        ]
        for (reason, name) in named {
            #expect(reason.description == name)
        }
        #expect(named.map(\.0.rawValue) == [0, 1, 2, 3, 4, 5, 6, 8, 9, 10])
    }

    @Test(.tags(.`section 5.1.2.7`))
    func `The extensions of a CRL stand alone in one explicit tag and are not empty`() throws {
        let list = IETF.RFC.`5280`.TBSCertList(
            signature: ecdsaWithSHA256,
            issuer: try issuerName(),
            thisUpdate: try thisUpdate()
        )
        let content = try derBytes(of: list).dropFirst(2)
        for tail: [UInt8] in [[0x80, 0x00], [0xA0, 0x00], [0xA0, 0x02, 0x30, 0x00], [0xA0, 0x04, 0x30, 0x00, 0x30, 0x00]] {
            let bytes = [0x30, UInt8(content.count + tail.count)] + content + tail
            #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) { _ = try IETF.RFC.`5280`.TBSCertList(derEncoded: bytes) }
        }
        #expect(try IETF.RFC.`5280`.TBSCertList(derEncoded: [0x30, UInt8(content.count)] + content) == list)
    }

    @Test(.tags(.`section 5.3`))
    func `The extensions of an entry are not empty`() throws {
        let entry = IETF.RFC.`5280`.TBSCertList.RevokedCertificate(
            userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(1)),
            revocationDate: try thisUpdate()
        )
        let content = try derBytes(of: entry).dropFirst(2)
        #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) {
            _ = try IETF.RFC.`5280`.TBSCertList.RevokedCertificate(derEncoded: [0x30, UInt8(content.count + 2)] + content + [0x30, 0x00])
        }
    }

    @Test
    func `A CRL for attribute certificates only round-trips and does not conform`() throws {
        let point = IETF.RFC.`5280`.IssuingDistributionPoint(onlyContainsAttributeCerts: true)
        #expect(try roundTrips(point))
        #expect(try derBytes(of: point) == [0x30, 0x03, 0x85, 0x01, 0xFF])
        #expect(!point.isRFC5280Conformant)
    }
}
