public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct SubjectDirectoryAttributes: Hashable, Sendable {
        public var attributes: [IETF.RFC.`5280`.Attribute]

        public init(_ attributes: [IETF.RFC.`5280`.Attribute]) {
            self.attributes = attributes
        }
    }
}

extension IETF.RFC.`5280`.SubjectDirectoryAttributes: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        let attributes = try ISO.`8825`.DER.sequence(
            of: IETF.RFC.`5280`.Attribute.self,
            identifier: identifier,
            rootNode: node
        )
        guard !attributes.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "SubjectDirectoryAttributes is SEQUENCE SIZE (1..MAX) OF Attribute; got an empty sequence"
            )
        }
        self.attributes = attributes
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard !self.attributes.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "SubjectDirectoryAttributes is SEQUENCE SIZE (1..MAX) OF Attribute; got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            for attribute in self.attributes {
                try coder.serialize(attribute)
            }
        }
    }
}

extension IETF.RFC.`5280`.SubjectDirectoryAttributes {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.subjectDirectoryAttributes
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-subjectDirectoryAttributes, got \(certificateExtension.extnID)")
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
