public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct CertificatePolicies: Hashable {
        public var policies: [IETF.RFC.`5280`.PolicyInformation]

        public init(_ policies: [IETF.RFC.`5280`.PolicyInformation]) {
            self.policies = policies
        }
    }
}

extension IETF.RFC.`5280`.CertificatePolicies {
    public var hasDuplicatePolicies: Bool {
        var seen: Set<ISO.`8824`.`1`.ObjectIdentifier> = []
        for policy in self.policies where !seen.insert(policy.policyIdentifier).inserted {
            return true
        }
        return false
    }

    public var assertsAnyPolicy: Bool {
        self.policies.contains { $0.isAnyPolicy }
    }

    public var isRFC5280Conformant: Bool {
        !self.hasDuplicatePolicies && self.policies.allSatisfy { $0.isRFC5280Conformant }
    }
}

extension IETF.RFC.`5280`.CertificatePolicies: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        let policies = try unknown.elements(of: node, identifier: identifier) { node throws(ISO.`8824`.`1`.Error) in
            try IETF.RFC.`5280`.PolicyInformation(derEncoded: node, withIdentifier: .sequence, unknown: unknown)
        }
        guard !policies.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "certificatePolicies is SEQUENCE SIZE (1..MAX) OF PolicyInformation; got an empty sequence"
            )
        }
        self.policies = policies
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard !self.policies.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "certificatePolicies is SEQUENCE SIZE (1..MAX) OF PolicyInformation; got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            for policy in self.policies {
                try coder.serialize(policy)
            }
        }
    }
}

extension IETF.RFC.`5280`.CertificatePolicies {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.certificatePolicies
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-certificatePolicies, got \(certificateExtension.extnID)")
        }
        self = try Self(
            derEncoded: try ISO.`8825`.`1`.DER.parse(certificateExtension.extnValue.bytes),
            withIdentifier: Self.defaultIdentifier,
            unknown: IETF.RFC.`5280`.UnknownElements(certificateExtension)
        )
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
