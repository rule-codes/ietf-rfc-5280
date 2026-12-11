public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct AuthorityInformationAccess: Hashable, Sendable {
        public var descriptions: [IETF.RFC.`5280`.AccessDescription]

        public init(_ descriptions: [IETF.RFC.`5280`.AccessDescription]) {
            self.descriptions = descriptions
        }
    }
}

extension IETF.RFC.`5280`.AuthorityInformationAccess: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        let descriptions = try ISO.`8825`.DER.sequence(
            of: IETF.RFC.`5280`.AccessDescription.self,
            identifier: identifier,
            rootNode: node
        )
        guard !descriptions.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "AuthorityInfoAccessSyntax is SEQUENCE SIZE (1..MAX) OF AccessDescription; got an empty sequence")
        }
        self.descriptions = descriptions
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard !self.descriptions.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "AuthorityInfoAccessSyntax is SEQUENCE SIZE (1..MAX) OF AccessDescription; got an empty sequence")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            for description in self.descriptions {
                try coder.serialize(description)
            }
        }
    }
}

extension IETF.RFC.`5280`.AuthorityInformationAccess {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.authorityInformationAccess
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-pe-authorityInfoAccess, got \(certificateExtension.extnID)")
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
