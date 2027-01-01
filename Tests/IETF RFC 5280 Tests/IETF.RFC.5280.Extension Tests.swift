import Cardinal
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Extension Tests` {}

extension `IETF.RFC.5280.Extension Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.Extension Tests`.Test.Unit {

    @Test(.tags(.`section 4.2`))
    func `A critical extension encodes the boolean`() throws {
        let certificateExtension = IETF.RFC.`5280`.Extension(
            extnID: IETF.RFC.`5280`.Extension.ID.basicConstraints,
            critical: true,
            extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x30, 0x00])
        )
        let fixture: [UInt8] = [
            0x30, 0x0c,
            0x06, 0x03, 0x55, 0x1d, 0x13,
            0x01, 0x01, 0xff,
            0x04, 0x02, 0x30, 0x00,
        ]
        #expect(try derBytes(of: certificateExtension) == fixture)
        #expect(try IETF.RFC.`5280`.Extension(derEncoded: fixture) == certificateExtension)
    }

    @Test(.tags(.`section 4.2`))
    func `A non-critical extension omits the boolean`() throws {
        let certificateExtension = IETF.RFC.`5280`.Extension(
            extnID: IETF.RFC.`5280`.Extension.ID.basicConstraints,
            critical: false,
            extnValue: ISO.`8824`.`1`.OctetString(contentBytes: [0x30, 0x00])
        )
        let fixture: [UInt8] = [
            0x30, 0x09,
            0x06, 0x03, 0x55, 0x1d, 0x13,
            0x04, 0x02, 0x30, 0x00,
        ]
        #expect(try derBytes(of: certificateExtension) == fixture)
        #expect(try IETF.RFC.`5280`.Extension(derEncoded: fixture) == certificateExtension)
    }

    @Test(.tags(.`section 4.2.1`, .`section 4.2.2`, .`section A.2`))
    func `Extension identifiers carry the RFC 5280 assigned values`() {
        #expect(IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier.description == "2.5.29.35")
        #expect(IETF.RFC.`5280`.Extension.ID.subjectKeyIdentifier.description == "2.5.29.14")
        #expect(IETF.RFC.`5280`.Extension.ID.keyUsage.description == "2.5.29.15")
        #expect(IETF.RFC.`5280`.Extension.ID.subjectAlternativeName.description == "2.5.29.17")
        #expect(IETF.RFC.`5280`.Extension.ID.basicConstraints.description == "2.5.29.19")
        #expect(IETF.RFC.`5280`.Extension.ID.nameConstraints.description == "2.5.29.30")
        #expect(IETF.RFC.`5280`.Extension.ID.extendedKeyUsage.description == "2.5.29.37")
        #expect(IETF.RFC.`5280`.Extension.ID.authorityInformationAccess.description == "1.3.6.1.5.5.7.1.1")
    }
}

extension `IETF.RFC.5280.Extension Tests`.Test.`Edge Case` {

    @Test
    func `Rejects an explicitly encoded critical FALSE`() {
        let bytes: [UInt8] = [
            0x30, 0x0c,
            0x06, 0x03, 0x55, 0x1d, 0x13,
            0x01, 0x01, 0x00,
            0x04, 0x02, 0x30, 0x00,
        ]
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.Extension(derEncoded: bytes)
        }
    }

    @Test
    func `Typed decode rejects a mismatched extnID`() throws {
        let keyUsageExtension = try IETF.RFC.`5280`.KeyUsage(rawValue: 0x8000).makeExtension()
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.BasicConstraints(keyUsageExtension)
        }
    }
}

extension `IETF.RFC.5280.Extension Tests`.Test.Unit {
    private static let location = IETF.RFC.`5280`.DistributionPoint(
        distributionPoint: .fullName([.uniformResourceIdentifier("http://example.com/crl")])
    )

    private static let description = IETF.RFC.`5280`.AccessDescription(
        accessMethod: IETF.RFC.`5280`.AccessDescription.ID.caRepository,
        accessLocation: .uniformResourceIdentifier("http://example.com/ca")
    )

    private static func moment() throws -> ISO.`8824`.`1`.GeneralizedTime {
        try ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
    }

    @Test(.tags(.`section 4.2.1`, .`section A.2`))
    func `Each value is read back from its own extension and from no other`() throws {
        func check<Value: Equatable>(
            _ value: Value,
            _ found: IETF.RFC.`5280`.Extension,
            _ decode: (IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) -> Value
        ) throws {
            #expect(try decode(found) == value)
            var other = found
            other.extnID = [1, 2, 3]
            #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) { try decode(other) }
        }
        let access = IETF.RFC.`5280`.AuthorityInformationAccess([Self.description])
        try check(access, try access.makeExtension(), IETF.RFC.`5280`.AuthorityInformationAccess.init)
        let subjectAccess = IETF.RFC.`5280`.SubjectInformationAccess([Self.description])
        try check(subjectAccess, try subjectAccess.makeExtension(), IETF.RFC.`5280`.SubjectInformationAccess.init)
        let authorityKey = IETF.RFC.`5280`.AuthorityKeyIdentifier(keyIdentifier: Sample.keyIdentifier)
        try check(authorityKey, try authorityKey.makeExtension(), IETF.RFC.`5280`.AuthorityKeyIdentifier.init)
        let subjectKey = IETF.RFC.`5280`.SubjectKeyIdentifier(keyIdentifier: Sample.keyIdentifier)
        try check(subjectKey, try subjectKey.makeExtension(), IETF.RFC.`5280`.SubjectKeyIdentifier.init)
        let basic = IETF.RFC.`5280`.BasicConstraints(isCA: true, pathLenConstraint: 3)
        try check(basic, try basic.makeExtension(), IETF.RFC.`5280`.BasicConstraints.init)
        let points = IETF.RFC.`5280`.CRLDistributionPoints([Self.location])
        try check(points, try points.makeExtension(), IETF.RFC.`5280`.CRLDistributionPoints.init)
        let freshest = IETF.RFC.`5280`.FreshestCRL([Self.location])
        try check(freshest, try freshest.makeExtension(), IETF.RFC.`5280`.FreshestCRL.init)
        let issuing = IETF.RFC.`5280`.IssuingDistributionPoint(indirectCRL: true)
        try check(issuing, try issuing.makeExtension(), IETF.RFC.`5280`.IssuingDistributionPoint.init)
        let number = IETF.RFC.`5280`.CRLNumber(UInt64(300))
        try check(number, try number.makeExtension(), IETF.RFC.`5280`.CRLNumber.init)
        let delta = IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: number)
        try check(delta, try delta.makeExtension(), IETF.RFC.`5280`.DeltaCRLIndicator.init)
        try check(IETF.RFC.`5280`.CRLReason.superseded, try IETF.RFC.`5280`.CRLReason.superseded.makeExtension(), IETF.RFC.`5280`.CRLReason.init)
        let issuer = IETF.RFC.`5280`.CertificateIssuer([.directoryName(try Sample.name("Issuer"))])
        try check(issuer, try issuer.makeExtension(), IETF.RFC.`5280`.CertificateIssuer.init)
        let invalidity = IETF.RFC.`5280`.InvalidityDate(date: try Self.moment())
        try check(invalidity, try invalidity.makeExtension(), IETF.RFC.`5280`.InvalidityDate.init)
        let hold = IETF.RFC.`5280`.HoldInstructionCode(instruction: IETF.RFC.`5280`.HoldInstructionCode.ID.reject)
        try check(hold, try hold.makeExtension(), IETF.RFC.`5280`.HoldInstructionCode.init)
        let policies = IETF.RFC.`5280`.CertificatePolicies([IETF.RFC.`5280`.PolicyInformation(policyIdentifier: [1, 2, 3])])
        try check(policies, try policies.makeExtension(), IETF.RFC.`5280`.CertificatePolicies.init)
        let mappings = IETF.RFC.`5280`.PolicyMappings([IETF.RFC.`5280`.PolicyMappings.Mapping(issuerDomainPolicy: [1, 2, 3], subjectDomainPolicy: [1, 2, 4])])
        try check(mappings, try mappings.makeExtension(), IETF.RFC.`5280`.PolicyMappings.init)
        let policy = IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: 1, inhibitPolicyMapping: 2)
        try check(policy, try policy.makeExtension(), IETF.RFC.`5280`.PolicyConstraints.init)
        let inhibit = IETF.RFC.`5280`.InhibitAnyPolicy(skipCerts: 2)
        try check(inhibit, try inhibit.makeExtension(), IETF.RFC.`5280`.InhibitAnyPolicy.init)
        let purposes = IETF.RFC.`5280`.ExtendedKeyUsage([IETF.RFC.`5280`.ExtendedKeyUsage.ID.serverAuth])
        try check(purposes, try purposes.makeExtension(), IETF.RFC.`5280`.ExtendedKeyUsage.init)
        let usage = IETF.RFC.`5280`.KeyUsage(rawValue: 0x8000)
        try check(usage, try usage.makeExtension(), IETF.RFC.`5280`.KeyUsage.init)
        let names = IETF.RFC.`5280`.NameConstraints(permittedSubtrees: [IETF.RFC.`5280`.GeneralSubtree(base: .dNSName("example.com"))])
        try check(names, try names.makeExtension(), IETF.RFC.`5280`.NameConstraints.init)
        let subject = IETF.RFC.`5280`.SubjectAlternativeName([.dNSName("example.com")])
        try check(subject, try subject.makeExtension(), IETF.RFC.`5280`.SubjectAlternativeName.init)
        let alternative = IETF.RFC.`5280`.IssuerAlternativeName([.dNSName("example.com")])
        try check(alternative, try alternative.makeExtension(), IETF.RFC.`5280`.IssuerAlternativeName.init)
        let attributes = IETF.RFC.`5280`.SubjectDirectoryAttributes([
            IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.PrintableString("NL"))])
        ])
        try check(attributes, try attributes.makeExtension(), IETF.RFC.`5280`.SubjectDirectoryAttributes.init)
        let period = IETF.RFC.`5280`.PrivateKeyUsagePeriod(notBefore: try Self.moment())
        try check(period, try period.makeExtension(), IETF.RFC.`5280`.PrivateKeyUsagePeriod.init)
    }
}

extension `IETF.RFC.5280.Extension Tests`.Test.`Edge Case` {
    @Test(.tags(.`section A.2`))
    func `A field that must be there or hold one item is refused without it`() throws {
        func refuses<Value: ISO.`8825`.`1`.DER.Parseable>(_: Value.Type, _ bytes: [UInt8]) {
            #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: ""), "\(Value.self) \(bytes)") {
                _ = try Value(derEncoded: bytes)
            }
        }
        refuses(IETF.RFC.`5280`.Attribute.self, [0x30, 0x03, 0x06, 0x01, 0x2A])
        refuses(IETF.RFC.`5280`.AttributeTypeAndValue.self, [0x30, 0x03, 0x06, 0x01, 0x2A])
        refuses(IETF.RFC.`5280`.PolicyQualifierInfo.self, [0x30, 0x03, 0x06, 0x01, 0x2A])
        refuses(IETF.RFC.`5280`.PolicyInformation.self, [0x30, 0x05, 0x06, 0x01, 0x2A, 0x30, 0x00])
        refuses(IETF.RFC.`5280`.Certificate.self, [0x30, 0x00])
        refuses(IETF.RFC.`5280`.CertificateList.self, [0x30, 0x00])
        refuses(IETF.RFC.`5280`.CertificateIssuer.self, [0x30, 0x00])
        refuses(IETF.RFC.`5280`.FreshestCRL.self, [0x30, 0x00])
        refuses(IETF.RFC.`5280`.SubjectInformationAccess.self, [0x30, 0x00])
        refuses(IETF.RFC.`5280`.PrivateKeyUsagePeriod.self, [0x30, 0x00])
        refuses(IETF.RFC.`5280`.DistributionPoint.Name.self, [0xA0, 0x00])
        refuses(IETF.RFC.`5280`.DistributionPoint.self, [0x30, 0x04, 0x81, 0x02, 0x06, 0x40])
        refuses(IETF.RFC.`5280`.GeneralName.self, [0x84, 0x00])
        refuses(IETF.RFC.`5280`.GeneralName.self, [0xA4, 0x00])
        refuses(IETF.RFC.`5280`.GeneralName.self, [0xA4, 0x04, 0x30, 0x00, 0x30, 0x00])
        refuses(IETF.RFC.`5280`.Certificate.SerialNumber.self, [0x22, 0x03, 0x02, 0x01, 0x01])
        #expect(throws: ISO.`8824`.`1`.Error.self) { _ = try IETF.RFC.`5280`.Certificate.SerialNumber(derEncoded: [0x04, 0x01, 0x01]) }
        #expect(throws: ISO.`8824`.`1`.Error.self) { _ = try IETF.RFC.`5280`.DistributionPoint.Name(derEncoded: [0xA2, 0x00]) }
    }

    @Test(.tags(.`section A.2`))
    func `A list of at least one item is not written when it is empty`() {
        func refuses(_ value: some ISO.`8825`.`1`.DER.Serializable) {
            #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: ""), "\(type(of: value))") { _ = try derBytes(of: value) }
        }
        refuses(IETF.RFC.`5280`.CertificateIssuer([]))
        refuses(IETF.RFC.`5280`.FreshestCRL([]))
        refuses(IETF.RFC.`5280`.SubjectInformationAccess([]))
        refuses(IETF.RFC.`5280`.DistributionPoint.Name.fullName([]))
        refuses(IETF.RFC.`5280`.RelativeDistinguishedName([]))
        refuses(IETF.RFC.`5280`.PolicyInformation(policyIdentifier: [1, 2], policyQualifiers: []))
        refuses(IETF.RFC.`5280`.PrivateKeyUsagePeriod())
        refuses(IETF.RFC.`5280`.DistributionPoint(reasons: .all))
        refuses(IETF.RFC.`5280`.BasicConstraints(isCA: true, pathLenConstraint: Cardinal(UInt.max)))
    }
}
