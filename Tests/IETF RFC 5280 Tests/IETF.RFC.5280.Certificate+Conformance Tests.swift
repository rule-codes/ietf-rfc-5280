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

    @Test(.tags(.`section 4.1.2`))
    func `A certificate authority and an end entity conform`() throws {
        #expect(try Sample.certificate(Sample.certificateAuthority()).isRFC5280Conformant)
        #expect(try Sample.certificate([Sample.authorityKey()]).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.1.2.1`, .`section 4.1.2.4`, .`section 4.1.2.8`, .`section 4.1.2.9`))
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

    @Test(.tags(.`section 4.1.2.6`, .`section 4.2.1.6`))
    func `An empty subject needs a critical subjectAltName`() throws {
        let empty = IETF.RFC.`5280`.Name([])
        let names = IETF.RFC.`5280`.SubjectAlternativeName([try Sample.dns("example.com")])
        #expect(try !Sample.certificate([Sample.authorityKey()], subject: empty).isRFC5280Conformant)
        #expect(try !Sample.certificate([Sample.authorityKey(), names.makeExtension()], subject: empty).isRFC5280Conformant)
        #expect(try Sample.certificate([Sample.authorityKey(), names.makeExtension(criticality: .critical)], subject: empty).isRFC5280Conformant)
        #expect(try !Sample.certificate(Sample.certificateAuthority(), subject: empty).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.2`))
    func `One instance of each extension`() throws {
        #expect(try !Sample.certificate([Sample.authorityKey(), Sample.authorityKey()]).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.2.1.1`, .`section 4.2.1.2`))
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

    @Test(.tags(.`section 4.2.1.3`, .`section 4.2.1.9`))
    func `keyUsage and basicConstraints agree`() throws {
        #expect(try !Sample.certificate([Sample.authorityKey(), Sample.usage()]).isRFC5280Conformant)
        #expect(try !Sample.certificate([Sample.authorityKey(), Sample.usage(\.keyCertSign)]).isRFC5280Conformant)
        let length = try IETF.RFC.`5280`.BasicConstraints(isCA: false, pathLenConstraint: 1).makeExtension()
        #expect(try !Sample.certificate([Sample.authorityKey(), length]).isRFC5280Conformant)
        var authority = try Sample.certificateAuthority()
        authority[3] = try IETF.RFC.`5280`.BasicConstraints(isCA: true).makeExtension(criticality: .noncritical)
        #expect(try !Sample.certificate(authority).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.2.1.13`))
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

    @Test(.tags(.`section 4.2.1.13`))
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

    @Test(.tags(.`section 4.2.1.2`, .`section 4.2.1.10`, .`section 4.2.1.14`))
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

    @Test(.tags(.`section C.1`))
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

    @Test(.tags(.`section 4.1.2.7`, .`section C.2`))
    func `C2, an end entity certificate with an RSA key`() throws {
        let tbs = try read(AppendixC.rsaCertificate).tbsCertificate
        #expect(tbs.serialNumber == IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(18)))
        let found = try #require(tbs.extensions.first { $0.extnID == IETF.RFC.`5280`.Extension.ID.subjectAlternativeName })
        let mail = IETF.RFC.`5280`.GeneralName.rfc822Name(ISO.`8824`.`1`.IA5String("end.entity@example.com"))
        #expect(try IETF.RFC.`5280`.SubjectAlternativeName(found).names == [mail])
    }

    @Test(.tags(.`section 4.1.2.7`, .`section C.3`))
    func `C3, an end entity certificate with a DSA key`() throws {
        let tbs = try read(AppendixC.dsaCertificate).tbsCertificate
        #expect(tbs.serialNumber == IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(256)))
        #expect(tbs.signature.algorithm == [1, 2, 840, 10040, 4, 3])
        let found = try #require(tbs.extensions.first { $0.extnID == IETF.RFC.`5280`.Extension.ID.certificatePolicies })
        let policies = try IETF.RFC.`5280`.CertificatePolicies(found).policies
        #expect(policies.map(\.policyIdentifier) == [[2, 16, 840, 1, 101, 3, 2, 1, 48, 9]])
    }
}

extension `IETF.RFC.5280.Certificate+Conformance Tests` {
    private func signed(
        _ tbs: IETF.RFC.`5280`.TBSCertificate,
        by algorithm: IETF.RFC.`5280`.AlgorithmIdentifier = Sample.algorithm,
        bytes: [UInt8] = []
    ) throws -> IETF.RFC.`5280`.Certificate {
        IETF.RFC.`5280`.Certificate(
            tbsCertificate: tbs,
            signatureAlgorithm: algorithm,
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00]),
            tbsCertificateBytes: bytes
        )
    }

    @Test(.tags(.`section 4.1.1.2`, .`section 4.1.2.3`))
    func `A certificate states one signature algorithm and holds the bytes of its values`() throws {
        let tbs = try Sample.certificate([Sample.authorityKey()])
        let bytes = try derBytes(of: tbs)
        #expect(try signed(tbs, bytes: bytes).isRFC5280Conformant)
        #expect(try !signed(tbs, by: IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 2, 3]), bytes: bytes).isRFC5280Conformant)
        #expect(try !signed(tbs, bytes: bytes.dropLast()).isRFC5280Conformant)
        let unwritable = try Sample.certificate([Sample.authorityKey()], subject: IETF.RFC.`5280`.Name([IETF.RFC.`5280`.RelativeDistinguishedName([])]))
        #expect(try !signed(unwritable, bytes: bytes).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.1.2.5`))
    func `Both times are in the form of their year`() throws {
        let general = IETF.RFC.`5280`.Time.generalTime(
            try ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        )
        var first = try Sample.certificate([Sample.authorityKey()])
        first.validity.notBefore = general
        #expect(!first.isRFC5280Conformant)
        var last = try Sample.certificate([Sample.authorityKey()])
        last.validity.notAfter = general
        #expect(!last.isRFC5280Conformant)
    }

    @Test
    func `An extension that cannot be read does not conform`() throws {
        for identifier in IETF.RFC.`5280`.Path.recognizedExtensions + [
            IETF.RFC.`5280`.Extension.ID.subjectDirectoryAttributes, IETF.RFC.`5280`.Extension.ID.subjectInformationAccess,
        ] {
            let broken = IETF.RFC.`5280`.Extension(extnID: identifier, critical: false, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x01, 0x00]))
            let others = identifier == IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier ? [] : [try Sample.authorityKey()]
            #expect(try !Sample.certificate(others + [broken]).isRFC5280Conformant, "\(identifier)")
        }
        let unknown = IETF.RFC.`5280`.Extension(extnID: [1, 2, 3], critical: false, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x05, 0x00]))
        #expect(try Sample.certificate([Sample.authorityKey(), unknown]).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.2.1.9`))
    func `A path length needs keyCertSign, and a certificate authority without keyUsage critical constraints`() throws {
        let keys = [try Sample.authorityKey(), try Sample.subjectKey()]
        let length = try IETF.RFC.`5280`.BasicConstraints(isCA: true, pathLenConstraint: 0).makeExtension()
        #expect(try !Sample.certificate(keys + [length]).isRFC5280Conformant)
        #expect(try !Sample.certificate(keys + [length, Sample.usage(\.cRLSign)]).isRFC5280Conformant)
        let authority = IETF.RFC.`5280`.BasicConstraints(isCA: true)
        #expect(try Sample.certificate(keys + [authority.makeExtension()]).isRFC5280Conformant)
        #expect(try !Sample.certificate(keys + [authority.makeExtension(criticality: .noncritical)]).isRFC5280Conformant)
        #expect(try Sample.certificate(keys + [Sample.usage(\.cRLSign), authority.makeExtension(criticality: .noncritical)]).isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.1.2.6`))
    func `An issuer of CRLs has a subject`() throws {
        let names = try IETF.RFC.`5280`.SubjectAlternativeName([Sample.dns("example.com")]).makeExtension(criticality: .critical)
        let found = try Sample.certificate([Sample.authorityKey(), names, Sample.usage(\.cRLSign)], subject: IETF.RFC.`5280`.Name([]))
        #expect(!found.isRFC5280Conformant)
        let signer = try Sample.certificate([Sample.authorityKey(), names, Sample.usage(\.digitalSignature)], subject: IETF.RFC.`5280`.Name([]))
        #expect(signer.isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.2.1.8`, .`section 4.2.1.15`, .`section 4.2.2.1`, .`section 4.2.2.2`))
    func `Extensions that conform and extensions that do not`() throws {
        let policy = IETF.RFC.`5280`.PolicyInformation(policyIdentifier: [1, 2, 3])
        let mapping = IETF.RFC.`5280`.PolicyMappings.Mapping(issuerDomainPolicy: [1, 2, 3], subjectDomainPolicy: [1, 2, 4])
        let any = IETF.RFC.`5280`.PolicyMappings.Mapping(issuerDomainPolicy: IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy, subjectDomainPolicy: [1, 2, 4])
        let attributes = IETF.RFC.`5280`.SubjectDirectoryAttributes([
            IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("NL"))])
        ])
        let point = IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName([try Sample.uri("http://example.com/crl")]))
        let relative = IETF.RFC.`5280`.DistributionPoint(
            distributionPoint: .nameRelativeToCRLIssuer(try #require(Sample.name("a").rdnSequence.first))
        )
        let access = IETF.RFC.`5280`.AuthorityInformationAccess([
            IETF.RFC.`5280`.AccessDescription(accessMethod: IETF.RFC.`5280`.AccessDescription.ID.ocsp, accessLocation: try Sample.uri("http://example.com/ocsp"))
        ])
        let conforming = [
            try IETF.RFC.`5280`.CertificatePolicies([policy]).makeExtension(),
            try IETF.RFC.`5280`.PolicyMappings([mapping]).makeExtension(),
            try IETF.RFC.`5280`.SubjectAlternativeName([Sample.dns("example.com")]).makeExtension(),
            try IETF.RFC.`5280`.IssuerAlternativeName([Sample.dns("example.com")]).makeExtension(),
            try attributes.makeExtension(),
            try IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: 0).makeExtension(criticality: .critical),
            try IETF.RFC.`5280`.ExtendedKeyUsage([IETF.RFC.`5280`.ExtendedKeyUsage.ID.serverAuth]).makeExtension(),
            try IETF.RFC.`5280`.InhibitAnyPolicy(skipCerts: 0).makeExtension(criticality: .critical),
            try IETF.RFC.`5280`.FreshestCRL([point]).makeExtension(),
            try access.makeExtension(),
        ]
        for found in conforming {
            #expect(try Sample.certificate([Sample.authorityKey(), found]).isRFC5280Conformant, "\(found.extnID)")
        }
        let others = [
            try IETF.RFC.`5280`.CertificatePolicies([policy, policy]).makeExtension(),
            try IETF.RFC.`5280`.PolicyMappings([any]).makeExtension(),
            try IETF.RFC.`5280`.SubjectAlternativeName([Sample.dns("")]).makeExtension(),
            try IETF.RFC.`5280`.IssuerAlternativeName([Sample.dns("")]).makeExtension(),
            try attributes.makeExtension(criticality: .critical),
            try IETF.RFC.`5280`.CRLDistributionPoints([relative]).makeExtension(),
            try IETF.RFC.`5280`.FreshestCRL([relative]).makeExtension(),
            try IETF.RFC.`5280`.FreshestCRL([point]).makeExtension(criticality: .critical),
            try access.makeExtension(criticality: .critical),
        ]
        for found in others {
            #expect(try !Sample.certificate([Sample.authorityKey(), found]).isRFC5280Conformant, "\(found.extnID)")
        }
        var critical = try Sample.authorityKey()
        critical.critical = true
        #expect(try !Sample.certificate([critical]).isRFC5280Conformant)
    }
}

extension `IETF.RFC.5280.Certificate+Conformance Tests` {
    @Test(.tags(.`section 4.2.1.1`, .`section A.2`))
    func `The issuer and the serial number of an authority key stand together or not at all`() throws {
        let issuer = [IETF.RFC.`5280`.GeneralName.directoryName(try Sample.name("Issuer"))]
        let serial = IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(1))
        for (identifier, conforms) in [
            (IETF.RFC.`5280`.AuthorityKeyIdentifier(keyIdentifier: Sample.keyIdentifier, authorityCertIssuer: issuer, authorityCertSerialNumber: serial), true),
            (IETF.RFC.`5280`.AuthorityKeyIdentifier(keyIdentifier: Sample.keyIdentifier), true),
            (IETF.RFC.`5280`.AuthorityKeyIdentifier(keyIdentifier: Sample.keyIdentifier, authorityCertIssuer: issuer), false),
            (IETF.RFC.`5280`.AuthorityKeyIdentifier(keyIdentifier: Sample.keyIdentifier, authorityCertSerialNumber: serial), false),
        ] {
            #expect(identifier.isRFC5280Conformant == conforms)
            #expect(try Sample.certificate([identifier.makeExtension()]).isRFC5280Conformant == conforms)
        }
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `A policy qualifier holds a URI or a notice that conforms`() throws {
        typealias Info = IETF.RFC.`5280`.PolicyQualifierInfo
        func notice(_ text: IETF.RFC.`5280`.DisplayText) throws -> Info {
            Info(policyQualifierID: Info.ID.unotice, qualifier: try ISO.`8825`.`1`.`Any`(erasing: IETF.RFC.`5280`.UserNotice(explicitText: text)))
        }
        func pointer(_ uri: String) throws -> Info {
            Info(policyQualifierID: Info.ID.cps, qualifier: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.IA5String(uri)))
        }
        for (qualifier, conforms) in [
            (try notice(.utf8String(ISO.`8824`.`1`.UTF8String("Notice"))), true),
            (try notice(.utf8String(ISO.`8824`.`1`.UTF8String(String(repeating: "a", count: 201)))), false),
            (try notice(.ia5String("Notice")), false),
            (try pointer("http://example.com/cps"), true),
            (try pointer("cps"), false),
        ] {
            let policy = IETF.RFC.`5280`.PolicyInformation(policyIdentifier: [1, 2, 3], policyQualifiers: [qualifier])
            let policies = try IETF.RFC.`5280`.CertificatePolicies([policy]).makeExtension()
            #expect(try Sample.certificate([Sample.authorityKey(), policies]).isRFC5280Conformant == conforms, "\(qualifier)")
        }
    }
}

extension `IETF.RFC.5280.Certificate+Conformance Tests` {
    @Test(.tags(.`section 4.1.1.2`, .`section 4.2.1.1`))
    func `An unsigned certificate omits the authority key, the parameters and the signature`() throws {
        let unsigned = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 3, 6, 1, 5, 5, 7, 6, 36])
        func conforms(by algorithm: IETF.RFC.`5280`.AlgorithmIdentifier, signature: ArraySlice<UInt8>) throws -> Bool {
            var tbs = try Sample.certificate([])
            tbs.signature = algorithm
            return try IETF.RFC.`5280`.Certificate(
                tbsCertificate: tbs,
                signatureAlgorithm: algorithm,
                signatureValue: ISO.`8824`.`1`.BitString(bytes: signature)
            ).isRFC5280Conformant
        }
        #expect(try conforms(by: unsigned, signature: []))
        #expect(try !conforms(by: unsigned, signature: [0x00]))
        #expect(try !conforms(by: Sample.algorithm, signature: []))
        var stated = unsigned
        stated.parameters = try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.Null())
        #expect(try !conforms(by: stated, signature: []))
    }

    @Test(.tags(.`section 4.2`, .`section 4.2.1.9`, .`section 4.2.1.13`, .`section 4.2.1.15`, .`section 4.2.2.1`))
    func `noRevAvail stands in no CA certificate and beside no pointer to revocation information`() throws {
        let key = try Sample.authorityKey()
        let noRevAvail = try Sample.noRevAvail()
        #expect(try Sample.certificate([key, noRevAvail]).isRFC5280Conformant)
        #expect(try !Sample.certificate([key, Sample.noRevAvail(criticality: .critical)]).isRFC5280Conformant)
        #expect(try Sample.certificate([key, Sample.ocspNoCheck()]).isRFC5280Conformant)
        #expect(try Sample.certificate([key, noRevAvail, Sample.access(IETF.RFC.`5280`.AccessDescription.ID.caIssuers)]).isRFC5280Conformant)
        #expect(try !Sample.certificate(Sample.certificateAuthority() + [noRevAvail]).isRFC5280Conformant)
        for pointer in try Sample.revocationPointers() {
            #expect(try Sample.certificate([key, pointer]).isRFC5280Conformant, "\(pointer.extnID)")
            #expect(try !Sample.certificate([key, noRevAvail, pointer]).isRFC5280Conformant, "\(pointer.extnID)")
        }
    }
}
