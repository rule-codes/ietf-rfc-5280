public import Cardinal
public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct PolicyConstraints: Hashable, Sendable {
        public var requireExplicitPolicy: Cardinal?

        public var inhibitPolicyMapping: Cardinal?

        public init(requireExplicitPolicy: Cardinal? = nil, inhibitPolicyMapping: Cardinal? = nil) {
            self.requireExplicitPolicy = requireExplicitPolicy
            self.inhibitPolicyMapping = inhibitPolicyMapping
        }
    }
}

extension IETF.RFC.`5280`.PolicyConstraints: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let requireExplicitPolicy: Cardinal? = try ISO.`8825`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            ).map { (value: Int) throws(ISO.`8824`.Error) -> Cardinal in
                try IETF.RFC.`5280`.cardinal(value, of: "SkipCerts")
            }
            let inhibitPolicyMapping: Cardinal? = try ISO.`8825`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            ).map { (value: Int) throws(ISO.`8824`.Error) -> Cardinal in
                try IETF.RFC.`5280`.cardinal(value, of: "SkipCerts")
            }
            guard requireExplicitPolicy != nil || inhibitPolicyMapping != nil else {
                throw ISO.`8824`.Error.invalidASN1Object(
                    reason: "PolicyConstraints must contain at least one of requireExplicitPolicy and inhibitPolicyMapping"
                )
            }
            return Self(requireExplicitPolicy: requireExplicitPolicy, inhibitPolicyMapping: inhibitPolicyMapping)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard self.requireExplicitPolicy != nil || self.inhibitPolicyMapping != nil else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "PolicyConstraints must contain at least one of requireExplicitPolicy and inhibitPolicyMapping"
            )
        }
        let requireExplicitPolicy = try self.requireExplicitPolicy.map { (value: Cardinal) throws(ISO.`8824`.Error) -> Int in
            try IETF.RFC.`5280`.integer(value, of: "SkipCerts")
        }
        let inhibitPolicyMapping = try self.inhibitPolicyMapping.map { (value: Cardinal) throws(ISO.`8824`.Error) -> Int in
            try IETF.RFC.`5280`.integer(value, of: "SkipCerts")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serializeOptionalImplicitlyTagged(
                requireExplicitPolicy,
                withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            )
            try coder.serializeOptionalImplicitlyTagged(
                inhibitPolicyMapping,
                withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            )
        }
    }
}

extension IETF.RFC.`5280`.PolicyConstraints {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.policyConstraints
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-policyConstraints, got \(certificateExtension.extnID)")
        }
        self = try Self(derEncoded: certificateExtension.extnValue.bytes)
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .critical) throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.Extension {
        var serializer = ISO.`8825`.DER.Serializer()
        try serializer.serialize(self)
        return IETF.RFC.`5280`.Extension(
            extnID: Self.extensionID,
            critical: criticality == .critical,
            extnValue: ISO.`8824`.OctetString(contentBytes: serializer.serializedBytes[...])
        )
    }
}
