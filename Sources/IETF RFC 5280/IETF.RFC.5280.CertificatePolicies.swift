public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct CertificatePolicies: Hashable, Sendable {
        public var policies: [IETF.RFC.`5280`.PolicyInformation]

        public init(_ policies: [IETF.RFC.`5280`.PolicyInformation]) {
            self.policies = policies
        }
    }
}

extension IETF.RFC.`5280`.CertificatePolicies {
    public var hasDuplicatePolicies: Bool {
        var seen: Set<ISO.`8824`.ObjectIdentifier> = []
        for policy in self.policies where !seen.insert(policy.policyIdentifier).inserted {
            return true
        }
        return false
    }

    public var assertsAnyPolicy: Bool {
        self.policies.contains { $0.isAnyPolicy }
    }

    public var isRFC5280Conformant: Bool {
        !self.hasDuplicatePolicies && self.policies.allSatisfy(\.isRFC5280Conformant)
    }
}

extension IETF.RFC.`5280`.CertificatePolicies: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        let policies = try ISO.`8825`.DER.sequence(
            of: IETF.RFC.`5280`.PolicyInformation.self,
            identifier: identifier,
            rootNode: node
        )
        guard !policies.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "certificatePolicies is SEQUENCE SIZE (1..MAX) OF PolicyInformation; got an empty sequence"
            )
        }
        self.policies = policies
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard !self.policies.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "certificatePolicies is SEQUENCE SIZE (1..MAX) OF PolicyInformation; got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            for policy in self.policies {
                try coder.serialize(policy)
            }
        }
    }
}

extension IETF.RFC.`5280`.CertificatePolicies {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.certificatePolicies
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-certificatePolicies, got \(certificateExtension.extnID)")
        }
        self = try Self(derEncoded: certificateExtension.extnValue.bytes)
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical) throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.Extension {
        var serializer = ISO.`8825`.DER.Serializer()
        try serializer.serialize(self)
        return IETF.RFC.`5280`.Extension(
            extnID: Self.extensionID,
            critical: criticality == .critical,
            extnValue: ISO.`8824`.OctetString(contentBytes: serializer.serializedBytes[...])
        )
    }
}
