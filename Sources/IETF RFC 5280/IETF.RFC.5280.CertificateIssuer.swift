public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct CertificateIssuer: Hashable, Sendable {
        public var names: [IETF.RFC.`5280`.GeneralName]

        public init(_ names: [IETF.RFC.`5280`.GeneralName]) {
            self.names = names
        }
    }
}

extension IETF.RFC.`5280`.CertificateIssuer {
    public var isRFC5280Conformant: Bool {
        guard self.names.count == 1, let name = self.names.first else { return false }
        if case .directoryName = name { return true }
        return false
    }
}

extension IETF.RFC.`5280`.CertificateIssuer: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        let names = try ISO.`8825`.DER.sequence(
            of: IETF.RFC.`5280`.GeneralName.self,
            identifier: identifier,
            rootNode: node
        )
        guard !names.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "GeneralNames is SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence"
            )
        }
        self.names = names
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard !self.names.isEmpty else {
            throw ISO.`8824`.Error.invalidASN1Object(
                reason: "GeneralNames is SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            for name in self.names {
                try coder.serialize(name)
            }
        }
    }
}

extension IETF.RFC.`5280`.CertificateIssuer {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.certificateIssuer
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-certificateIssuer, got \(certificateExtension.extnID)")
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
