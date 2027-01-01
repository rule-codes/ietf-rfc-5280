import ISO_8824_1
import ISO_8825_1

@testable import IETF_RFC_5280

func derBytes<Value: ISO.`8825`.`1`.DER.Serializable>(of value: Value) throws(Value.ASN1Failure) -> [UInt8] {
    var serializer = ISO.`8825`.`1`.DER.Serializer()
    try serializer.serialize(value)
    return serializer.serializedBytes
}

func roundTrips<T: ISO.`8825`.`1`.DER.Parseable & ISO.`8825`.`1`.DER.Serializable & Equatable>(_ value: T) throws(T.ASN1Failure) -> Bool {
    let bytes = try derBytes(of: value)
    let reparsed = try T(derEncoded: bytes)
    let reserialized = try derBytes(of: reparsed)
    return reparsed == value && reserialized == bytes
}

enum Sample {}

extension Sample {
    static let algorithm = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 2, 840, 10045, 4, 3, 2])

    static func attribute(
        _ type: ISO.`8824`.`1`.ObjectIdentifier,
        _ value: some ISO.`8825`.`1`.DER.Serializable
    ) throws -> IETF.RFC.`5280`.AttributeTypeAndValue {
        IETF.RFC.`5280`.AttributeTypeAndValue(type: type, value: try ISO.`8825`.`1`.`Any`(erasing: value))
    }

    static func name(_ common: String) throws -> IETF.RFC.`5280`.Name {
        IETF.RFC.`5280`.Name([
            IETF.RFC.`5280`.RelativeDistinguishedName([
                try attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName, ISO.`8824`.`1`.UTF8String(common))
            ])
        ])
    }

    static func time(_ year: Int) throws -> IETF.RFC.`5280`.Time {
        try IETF.RFC.`5280`.Time(
            ISO.`8824`.`1`.GeneralizedTime(year: year, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        )
    }

    static let keyIdentifier = ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x02, 0x03])

    static func authorityKey() throws -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.AuthorityKeyIdentifier(keyIdentifier: keyIdentifier).makeExtension()
    }

    static func subjectKey() throws -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.SubjectKeyIdentifier(keyIdentifier: keyIdentifier).makeExtension()
    }

    static func usage(
        _ bits: WritableKeyPath<IETF.RFC.`5280`.KeyUsage, Bool>...
    ) throws -> IETF.RFC.`5280`.Extension {
        var usage = IETF.RFC.`5280`.KeyUsage()
        for bit in bits { usage[keyPath: bit] = true }
        return try usage.makeExtension()
    }

    static func certificateAuthority() throws -> [IETF.RFC.`5280`.Extension] {
        [
            try authorityKey(),
            try subjectKey(),
            try usage(\.keyCertSign, \.cRLSign),
            try IETF.RFC.`5280`.BasicConstraints(isCA: true, pathLenConstraint: 0).makeExtension(),
        ]
    }

    static func certificate(
        _ extensions: [IETF.RFC.`5280`.Extension],
        subject: IETF.RFC.`5280`.Name? = nil
    ) throws -> IETF.RFC.`5280`.TBSCertificate {
        IETF.RFC.`5280`.TBSCertificate(
            version: .v3,
            serialNumber: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(5)),
            signature: algorithm,
            issuer: try name("Issuer"),
            validity: IETF.RFC.`5280`.Validity(notBefore: try time(2026), notAfter: try time(2027)),
            subject: try subject ?? name("Subject"),
            subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo(
                algorithm: algorithm,
                subjectPublicKey: try ISO.`8824`.`1`.BitString(bytes: [0x04])
            ),
            extensions: extensions
        )
    }

    static func dns(_ text: String) throws -> IETF.RFC.`5280`.GeneralName {
        .dNSName(try ISO.`8824`.`1`.IA5String(text))
    }

    static func uri(_ text: String) throws -> IETF.RFC.`5280`.GeneralName {
        .uniformResourceIdentifier(try ISO.`8824`.`1`.IA5String(text))
    }
}

extension Sample {
    static func noRevAvail(criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical) throws -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(IETF.RFC.`5280`.Extension.ID.noRevAvail, criticality: criticality, encoding: ISO.`8824`.`1`.Null())
    }

    static func ocspNoCheck() throws -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(IETF.RFC.`5280`.Extension.ID.ocspNoCheck, criticality: .noncritical, encoding: ISO.`8824`.`1`.Null())
    }

    static func access(_ method: ISO.`8824`.`1`.ObjectIdentifier) throws -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.AuthorityInformationAccess([
            IETF.RFC.`5280`.AccessDescription(accessMethod: method, accessLocation: try uri("http://example.com/a"))
        ]).makeExtension()
    }

    static func revocationPointers() throws -> [IETF.RFC.`5280`.Extension] {
        let point = IETF.RFC.`5280`.DistributionPoint(distributionPoint: .fullName([try uri("http://example.com/crl")]))
        return [
            try IETF.RFC.`5280`.CRLDistributionPoints([point]).makeExtension(),
            try IETF.RFC.`5280`.FreshestCRL([point]).makeExtension(),
            try access(IETF.RFC.`5280`.AccessDescription.ID.ocsp),
        ]
    }
}
