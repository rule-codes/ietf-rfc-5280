import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.Certificate+Conformance Tests` {
    private func read(_ bytes: [UInt8]) throws -> IETF.RFC.`5280`.Certificate {
        let certificate = try IETF.RFC.`5280`.Certificate(derEncoded: bytes)
        #expect(try derBytes(of: certificate) == bytes)
        #expect(certificate.isRFC5280Conformant)
        return certificate
    }

    @Test
    func `A certificate authority and an end entity conform`() throws {
        #expect(try Sample.certificate(Sample.certificateAuthority()).isRFC5280Conformant)
        #expect(try Sample.certificate([Sample.authorityKey()]).isRFC5280Conformant)
    }

    @Test
    func `Version, serial number, issuer, unique identifiers`() throws {
        let base = try Sample.certificate([Sample.authorityKey()])
        var version = base
        version.version = .v2
        #expect(!version.isRFC5280Conformant)
        var serial = base
        serial.serialNumber = IETF.RFC.`5280`.Certificate.SerialNumber(bytes: [0x00])
        #expect(!serial.isRFC5280Conformant)
        var issuer = base
        issuer.issuer = IETF.RFC.`5280`.Name([])
        #expect(!issuer.isRFC5280Conformant)
        var unique = base
        unique.issuerUniqueID = try ISO.`8824`.`1`.BitString(bytes: [0x01])
        #expect(!unique.isRFC5280Conformant)
    }

    @Test
    func `An empty subject needs a critical subjectAltName`() throws {
        let empty = IETF.RFC.`5280`.Name([])
        let names = IETF.RFC.`5280`.SubjectAlternativeName([try Sample.dns("example.com")])
        #expect(try !Sample.certificate([Sample.authorityKey()], subject: empty).isRFC5280Conformant)
        #expect(try !Sample.certificate([Sample.authorityKey(), names.makeExtension()], subject: empty).isRFC5280Conformant)
        #expect(try Sample.certificate([Sample.authorityKey(), names.makeExtension(criticality: .critical)], subject: empty).isRFC5280Conformant)
        #expect(try !Sample.certificate(Sample.certificateAuthority(), subject: empty).isRFC5280Conformant)
    }

    @Test
    func `One instance of each extension`() throws {
        #expect(try !Sample.certificate([Sample.authorityKey(), Sample.authorityKey()]).isRFC5280Conformant)
    }

    @Test
    func `Key identifiers`() throws {
        #expect(try !Sample.certificate([]).isRFC5280Conformant)
        var withoutSubjectKey = try Sample.certificateAuthority()
        withoutSubjectKey.remove(at: 1)
        #expect(try !Sample.certificate(withoutSubjectKey).isRFC5280Conformant)
        let byName = try IETF.RFC.`5280`.AuthorityKeyIdentifier(
            authorityCertIssuer: [.directoryName(Sample.name("Issuer"))],
            authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(1))
        ).makeExtension()
        #expect(try !Sample.certificate([byName]).isRFC5280Conformant)
    }

    @Test
    func `keyUsage and basicConstraints agree`() throws {
        #expect(try !Sample.certificate([Sample.authorityKey(), Sample.usage()]).isRFC5280Conformant)
        #expect(try !Sample.certificate([Sample.authorityKey(), Sample.usage(\.keyCertSign)]).isRFC5280Conformant)
        let length = try IETF.RFC.`5280`.BasicConstraints(isCA: false, pathLenConstraint: 1).makeExtension()
        #expect(try !Sample.certificate([Sample.authorityKey(), length]).isRFC5280Conformant)
        var authority = try Sample.certificateAuthority()
        authority[3] = try IETF.RFC.`5280`.BasicConstraints(isCA: true).makeExtension(criticality: .noncritical)
        #expect(try !Sample.certificate(authority).isRFC5280Conformant)
    }

    @Test
    func `One distribution point covers all reasons`() throws {
        let location = IETF.RFC.`5280`.DistributionPoint.Name.fullName([try Sample.uri("http://example.com/crl")])
        var partial = IETF.RFC.`5280`.ReasonFlags()
        partial.keyCompromise = true
        let segmented = try IETF.RFC.`5280`.CRLDistributionPoints([
            IETF.RFC.`5280`.DistributionPoint(distributionPoint: location, reasons: partial)
        ]).makeExtension()
        #expect(try !Sample.certificate([Sample.authorityKey(), segmented]).isRFC5280Conformant)
        let whole = try IETF.RFC.`5280`.CRLDistributionPoints([
            IETF.RFC.`5280`.DistributionPoint(distributionPoint: location)
        ]).makeExtension()
        #expect(try Sample.certificate([Sample.authorityKey(), whole]).isRFC5280Conformant)
    }

    @Test
    func `A distribution point names as CRL issuer only another issuer than the certificate's`() throws {
        let location = IETF.RFC.`5280`.DistributionPoint.Name.fullName([try Sample.uri("http://example.com/crl")])
        func points(crlIssuer: IETF.RFC.`5280`.Name) throws -> IETF.RFC.`5280`.Extension {
            try IETF.RFC.`5280`.CRLDistributionPoints([
                IETF.RFC.`5280`.DistributionPoint(distributionPoint: location, cRLIssuer: [.directoryName(crlIssuer)])
            ]).makeExtension()
        }
        #expect(try Sample.certificate([Sample.authorityKey(), points(crlIssuer: Sample.name("CRL Issuer"))]).isRFC5280Conformant)
        #expect(try !Sample.certificate([Sample.authorityKey(), points(crlIssuer: Sample.name("Issuer"))]).isRFC5280Conformant)
    }

    @Test
    func `Criticality that each extension must have`() throws {
        let names = IETF.RFC.`5280`.NameConstraints(
            permittedSubtrees: [IETF.RFC.`5280`.GeneralSubtree(base: try Sample.dns("example.com"))]
        )
        let authority = try Sample.certificateAuthority()
        #expect(try Sample.certificate(authority + [names.makeExtension()]).isRFC5280Conformant)
        #expect(try !Sample.certificate(authority + [names.makeExtension(criticality: .noncritical)]).isRFC5280Conformant)
        #expect(try !Sample.certificate([Sample.authorityKey(), names.makeExtension()]).isRFC5280Conformant)

        let wrong: [IETF.RFC.`5280`.Extension] = [
            try IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: 0).makeExtension(criticality: .noncritical),
            try IETF.RFC.`5280`.InhibitAnyPolicy(skipCerts: 0).makeExtension(criticality: .noncritical),
            try IETF.RFC.`5280`.SubjectInformationAccess([
                IETF.RFC.`5280`.AccessDescription(
                    accessMethod: IETF.RFC.`5280`.AccessDescription.ID.caRepository,
                    accessLocation: try Sample.uri("http://example.com/ca")
                )
            ]).makeExtension(criticality: .critical),
        ]
        for found in wrong {
            #expect(try !Sample.certificate(authority + [found]).isRFC5280Conformant, "\(found.extnID)")
        }
        var criticalKey = authority
        criticalKey[1].critical = true
        #expect(try !Sample.certificate(criticalKey).isRFC5280Conformant)
    }

    @Test
    func `C1, a self-signed certificate`() throws {
        let tbs = try read(AppendixC.selfSignedCertificate).tbsCertificate
        #expect(tbs.version == .v3)
        #expect(tbs.serialNumber == IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(17)))
        #expect(tbs.issuer == tbs.subject)
        #expect(tbs.issuer.rdnSequence.count == 3)
        #expect(tbs.validity.notBefore.year == 2004 && tbs.validity.notAfter.year == 2005)
        let constraints = try #require(tbs.extensions.first { $0.extnID == IETF.RFC.`5280`.Extension.ID.basicConstraints })
        #expect(try IETF.RFC.`5280`.BasicConstraints(constraints).isCA)
    }

    @Test
    func `C2, an end entity certificate with an RSA key`() throws {
        let tbs = try read(AppendixC.rsaCertificate).tbsCertificate
        #expect(tbs.serialNumber == IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(18)))
        let found = try #require(tbs.extensions.first { $0.extnID == IETF.RFC.`5280`.Extension.ID.subjectAlternativeName })
        let mail = IETF.RFC.`5280`.GeneralName.rfc822Name(ISO.`8824`.`1`.IA5String("end.entity@example.com"))
        #expect(try IETF.RFC.`5280`.SubjectAlternativeName(found).names == [mail])
    }

    @Test
    func `C3, an end entity certificate with a DSA key`() throws {
        let tbs = try read(AppendixC.dsaCertificate).tbsCertificate
        #expect(tbs.serialNumber == IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(256)))
        #expect(tbs.signature.algorithm == [1, 2, 840, 10040, 4, 3])
        let found = try #require(tbs.extensions.first { $0.extnID == IETF.RFC.`5280`.Extension.ID.certificatePolicies })
        let policies = try IETF.RFC.`5280`.CertificatePolicies(found).policies
        #expect(policies.map(\.policyIdentifier) == [[2, 16, 840, 1, 101, 3, 2, 1, 48, 9]])
    }
}
