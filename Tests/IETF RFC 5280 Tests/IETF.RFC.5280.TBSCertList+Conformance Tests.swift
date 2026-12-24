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

    @Test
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

    @Test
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

    @Test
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

    @Test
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

    @Test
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
