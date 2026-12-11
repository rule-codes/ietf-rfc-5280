public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct PolicyMappings: Hashable, Sendable {
        public var mappings: [IETF.RFC.`5280`.PolicyMappings.Mapping]

        public init(_ mappings: [IETF.RFC.`5280`.PolicyMappings.Mapping]) {
            self.mappings = mappings
        }
    }
}

extension IETF.RFC.`5280`.PolicyMappings {
    public var isRFC5280Conformant: Bool {
        self.mappings.allSatisfy(\.isRFC5280Conformant)
    }
}

extension IETF.RFC.`5280`.PolicyMappings: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        let mappings = try ISO.`8825`.DER.sequence(
            of: IETF.RFC.`5280`.PolicyMappings.Mapping.self,
            identifier: identifier,
            rootNode: node
        )
        guard !mappings.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "PolicyMappings is SEQUENCE SIZE (1..MAX); got an empty sequence"
            )
        }
        self.mappings = mappings
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard !self.mappings.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "PolicyMappings is SEQUENCE SIZE (1..MAX); got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            for mapping in self.mappings {
                try coder.serialize(mapping)
            }
        }
    }
}

extension IETF.RFC.`5280`.PolicyMappings {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.policyMappings
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-policyMappings, got \(certificateExtension.extnID)")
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
