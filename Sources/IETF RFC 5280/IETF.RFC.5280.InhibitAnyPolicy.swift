public import Cardinal
public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct InhibitAnyPolicy: Hashable, Sendable {
        public var skipCerts: Cardinal

        public init(skipCerts: Cardinal) {
            self.skipCerts = skipCerts
        }
    }
}

extension IETF.RFC.`5280`.InhibitAnyPolicy: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .integer
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self.skipCerts = try IETF.RFC.`5280`.cardinal(
            try Int(derEncoded: node, withIdentifier: identifier),
            of: "SkipCerts"
        )
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try IETF.RFC.`5280`.integer(self.skipCerts, of: "SkipCerts").serialize(into: &coder, withIdentifier: identifier)
    }
}

extension IETF.RFC.`5280`.InhibitAnyPolicy {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.inhibitAnyPolicy
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-inhibitAnyPolicy, got \(certificateExtension.extnID)")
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
