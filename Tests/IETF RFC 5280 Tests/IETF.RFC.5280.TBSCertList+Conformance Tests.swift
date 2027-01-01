import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.TBSCertList+Conformance Tests` {
    private func list(
        _ extensions: [IETF.RFC.`5280`.Extension]? = nil,
        entry: [IETF.RFC.`5280`.Extension] = []
    ) throws -> IETF.RFC.`5280`.TBSCertList {
        IETF.RFC.`5280`.TBSCertList(
            version: .v2,
            signature: Sample.algorithm,
            issuer: try Sample.name("Issuer"),
            thisUpdate: try Sample.time(2026),
            nextUpdate: try Sample.time(2027),
            revokedCertificates: [
                IETF.RFC.`5280`.TBSCertList.RevokedCertificate(
                    userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(1)),
                    revocationDate: try Sample.time(2026),
                    crlEntryExtensions: entry
                )
            ],
            crlExtensions: try extensions ?? base()
        )
    }

    private func base() throws -> [IETF.RFC.`5280`.Extension] {
        [try Sample.authorityKey(), try IETF.RFC.`5280`.CRLNumber(UInt64(1)).makeExtension()]
    }

    @Test(.tags(.`section 5`, .`section 5.1.2.1`, .`section 5.1.2.5`, .`section 5.2`, .`section 5.2.1`))
    func `Version, nextUpdate, number and key identifier are required`() throws {
        #expect(try list().isRFC5280Conformant)
        var version = try list()
        version.version = nil
        #expect(!version.isRFC5280Conformant)
        var next = try list()
        next.nextUpdate = nil
        #expect(!next.isRFC5280Conformant)
        #expect(try !list([base()[0]]).isRFC5280Conformant)
        #expect(try !list([base()[1]]).isRFC5280Conformant)
    }

    @Test(.tags(.`section 5.2.6`))
    func `freshestCRL holds only names and is never in a delta CRL`() throws {
        let location = IETF.RFC.`5280`.DistributionPoint.Name.fullName([try Sample.uri("http://example.com/delta")])
        let plain = try IETF.RFC.`5280`.FreshestCRL([IETF.RFC.`5280`.DistributionPoint(distributionPoint: location)]).makeExtension()
        #expect(try list(base() + [plain]).isRFC5280Conformant)
        let reasons = try IETF.RFC.`5280`.FreshestCRL([
            IETF.RFC.`5280`.DistributionPoint(distributionPoint: location, reasons: IETF.RFC.`5280`.ReasonFlags(rawValue: 0x4000))
        ]).makeExtension()
        #expect(try !list(base() + [reasons]).isRFC5280Conformant)
        let delta = try IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: IETF.RFC.`5280`.CRLNumber(UInt64(1))).makeExtension()
        #expect(try list(base() + [delta]).isRFC5280Conformant)
        #expect(try !list(base() + [delta, plain]).isRFC5280Conformant)
    }

    @Test(.tags(.`section 5.2.7`))
    func `authorityInfoAccess holds only caIssuers`() throws {
        for (method, expected) in [
            (IETF.RFC.`5280`.AccessDescription.ID.caIssuers, true),
            (IETF.RFC.`5280`.AccessDescription.ID.ocsp, false),
        ] {
            let access = try IETF.RFC.`5280`.AuthorityInformationAccess([
                IETF.RFC.`5280`.AccessDescription(accessMethod: method, accessLocation: try Sample.uri("http://example.com/ca"))
            ]).makeExtension()
            #expect(try list(base() + [access]).isRFC5280Conformant == expected)
        }
    }

    @Test(.tags(.`section 5.3.1`, .`section 5.3.2`))
    func `removeFromCRL only in a delta CRL, and no fraction of a second`() throws {
        let removed = try IETF.RFC.`5280`.CRLReason.removeFromCRL.makeExtension()
        #expect(try !list(entry: [removed]).isRFC5280Conformant)
        let delta = try IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: IETF.RFC.`5280`.CRLNumber(UInt64(1))).makeExtension()
        #expect(try list(base() + [delta], entry: [removed]).isRFC5280Conformant)
        let fraction = try IETF.RFC.`5280`.InvalidityDate(
            date: ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0.5)
        ).makeExtension()
        #expect(try !list(entry: [fraction]).isRFC5280Conformant)
    }

    @Test(.tags(.`section C.4`))
    func `C4, a CRL`() throws {
        let list = try IETF.RFC.`5280`.CertificateList(derEncoded: AppendixC.revocationList)
        #expect(try derBytes(of: list) == AppendixC.revocationList)
        #expect(list.isRFC5280Conformant)
        let entry = try #require(list.tbsCertList.revokedCertificates.first)
        #expect(entry.userCertificate == IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(18)))
        let reason = try #require(entry.crlEntryExtensions.first)
        #expect(try IETF.RFC.`5280`.CRLReason(reason) == .keyCompromise)
        let number = try #require(list.tbsCertList.crlExtensions.first { $0.extnID == IETF.RFC.`5280`.Extension.ID.cRLNumber })
        #expect(try IETF.RFC.`5280`.CRLNumber(number) == IETF.RFC.`5280`.CRLNumber(UInt64(12)))
    }
}

extension `IETF.RFC.5280.TBSCertList+Conformance Tests` {
    private func marked(_ found: IETF.RFC.`5280`.Extension, critical: Bool) -> IETF.RFC.`5280`.Extension {
        var found = found
        found.critical = critical
        return found
    }

    @Test(.tags(.`section 5.1.2.3`, .`section 5.1.2.4`, .`section 5.1.2.5`))
    func `The issuer has a name and both times are in the form of their year`() throws {
        var nameless = try list()
        nameless.issuer = IETF.RFC.`5280`.Name([])
        #expect(!nameless.isRFC5280Conformant)
        var long = try list()
        long.issuer = try Sample.name(String(repeating: "a", count: 65))
        #expect(!long.isRFC5280Conformant)
        let general = IETF.RFC.`5280`.Time.generalTime(
            try ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        )
        var this = try list()
        this.thisUpdate = general
        #expect(!this.isRFC5280Conformant)
        var next = try list()
        next.nextUpdate = general
        #expect(!next.isRFC5280Conformant)
    }

    @Test(.tags(.`section 5.2.1`, .`section 5.2.2`, .`section 5.2.3`, .`section 5.2.6`, .`section 5.2.7`))
    func `Each CRL extension has its criticality and conforms itself`() throws {
        let number = try base()[1]
        let key = try Sample.authorityKey()
        let byName = try IETF.RFC.`5280`.AuthorityKeyIdentifier(
            authorityCertIssuer: [.directoryName(Sample.name("Issuer"))],
            authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(1))
        ).makeExtension()
        let delta = try IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: IETF.RFC.`5280`.CRLNumber(UInt64(1))).makeExtension()
        let long = IETF.RFC.`5280`.CRLNumber(bytes: ArraySlice([0x01] + [UInt8](repeating: 0, count: 20)))
        let scope = try IETF.RFC.`5280`.IssuingDistributionPoint(indirectCRL: true).makeExtension()
        let names = try IETF.RFC.`5280`.IssuerAlternativeName([Sample.dns("example.com")]).makeExtension()
        let point = IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName([try Sample.uri("http://example.com/delta")]))
        let access = try IETF.RFC.`5280`.AuthorityInformationAccess([
            IETF.RFC.`5280`.AccessDescription(accessMethod: IETF.RFC.`5280`.AccessDescription.ID.caIssuers, accessLocation: Sample.uri("http://example.com/ca"))
        ]).makeExtension()
        let unknown = IETF.RFC.`5280`.Extension(extnID: [1, 2, 3], critical: false, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: []))
        for added in [[scope], [names], [delta], [unknown], [access], [scope, names]] {
            #expect(try list(base() + added).isRFC5280Conformant, "\(added.map(\.extnID))")
        }
        let refused: [[IETF.RFC.`5280`.Extension]] = [
            [marked(key, critical: true), number],
            [byName, number],
            [key, marked(number, critical: true)],
            [key, try long.makeExtension()],
            [key, number, number],
            [key, number, marked(delta, critical: false)],
            [key, number, try IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: long).makeExtension()],
            [key, number, marked(scope, critical: false)],
            [key, number, try IETF.RFC.`5280`.IssuingDistributionPoint().makeExtension()],
            [key, number, try IETF.RFC.`5280`.IssuerAlternativeName([Sample.dns("")]).makeExtension()],
            [key, number, try IETF.RFC.`5280`.FreshestCRL([point]).makeExtension(criticality: .critical)],
            [key, number, try IETF.RFC.`5280`.FreshestCRL([IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [.directoryName(Sample.name("Issuer"))])]).makeExtension()],
            [key, number, marked(access, critical: true)],
            [key, IETF.RFC.`5280`.Extension(extnID: number.extnID, critical: false, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x05, 0x00]))],
        ]
        for extensions in refused {
            #expect(try !list(extensions).isRFC5280Conformant, "\(extensions)")
        }
    }

    @Test(.tags(.`section 5.1.2.6`, .`section 5.3`, .`section 5.3.1`, .`section 5.3.2`, .`section 5.3.3`))
    func `Each entry extension has its criticality and conforms itself`() throws {
        let reason = try IETF.RFC.`5280`.CRLReason.keyCompromise.makeExtension()
        let invalidity = try IETF.RFC.`5280`.InvalidityDate(
            date: ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        ).makeExtension()
        let issuer = try IETF.RFC.`5280`.CertificateIssuer([.directoryName(Sample.name("Issuer"))]).makeExtension()
        let unknown = IETF.RFC.`5280`.Extension(extnID: [1, 2, 3], critical: false, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: []))
        #expect(try list(entry: [reason, invalidity, issuer, unknown]).isRFC5280Conformant)
        let refused: [[IETF.RFC.`5280`.Extension]] = [
            [marked(reason, critical: true)],
            [try IETF.RFC.`5280`.CRLReason.unspecified.makeExtension()],
            [reason, reason],
            [marked(invalidity, critical: true)],
            [marked(issuer, critical: false)],
            [try IETF.RFC.`5280`.CertificateIssuer([Sample.dns("example.com")]).makeExtension()],
        ]
        for extensions in refused {
            #expect(try !list(entry: extensions).isRFC5280Conformant, "\(extensions)")
        }
        var serial = try list()
        serial.revokedCertificates[0].userCertificate = IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(0))
        #expect(!serial.isRFC5280Conformant)
        var date = try list()
        date.revokedCertificates[0].revocationDate = .generalTime(
            try ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        )
        #expect(!date.isRFC5280Conformant)
    }
}
