public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct SubjectKeyIdentifier: Hashable, Sendable {
        public var keyIdentifier: ISO.`8824`.OctetString

        public init(keyIdentifier: ISO.`8824`.OctetString) {
            self.keyIdentifier = keyIdentifier
        }
    }
}

extension IETF.RFC.`5280`.SubjectKeyIdentifier: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        ISO.`8824`.OctetString.defaultIdentifier
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self.keyIdentifier = try ISO.`8824`.OctetString(derEncoded: node, withIdentifier: identifier)
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try self.keyIdentifier.serialize(into: &coder, withIdentifier: identifier)
    }
}

extension IETF.RFC.`5280`.SubjectKeyIdentifier {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.subjectKeyIdentifier
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-subjectKeyIdentifier, got \(certificateExtension.extnID)")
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
