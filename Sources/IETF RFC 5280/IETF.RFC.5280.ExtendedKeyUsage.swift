public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct ExtendedKeyUsage: Hashable, Sendable {
        public var keyPurposeIDs: [ISO.`8824`.ObjectIdentifier]

        public init(_ keyPurposeIDs: [ISO.`8824`.ObjectIdentifier]) {
            self.keyPurposeIDs = keyPurposeIDs
        }
    }
}

extension IETF.RFC.`5280`.ExtendedKeyUsage: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        let keyPurposeIDs = try ISO.`8825`.DER.sequence(
            of: ISO.`8824`.ObjectIdentifier.self,
            identifier: identifier,
            rootNode: node
        )
        guard !keyPurposeIDs.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "ExtKeyUsageSyntax is SEQUENCE SIZE (1..MAX) OF KeyPurposeId; got an empty sequence")
        }
        self.keyPurposeIDs = keyPurposeIDs
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard !self.keyPurposeIDs.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "ExtKeyUsageSyntax is SEQUENCE SIZE (1..MAX) OF KeyPurposeId; got an empty sequence")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            for keyPurposeID in self.keyPurposeIDs {
                try coder.serialize(keyPurposeID)
            }
        }
    }
}

extension IETF.RFC.`5280`.ExtendedKeyUsage {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.extendedKeyUsage
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-extKeyUsage, got \(certificateExtension.extnID)")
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
