public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct CertificateIssuer: Hashable {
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

extension IETF.RFC.`5280`.CertificateIssuer: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        let names = try ISO.`8825`.`1`.DER.sequence(
            of: IETF.RFC.`5280`.GeneralName.self,
            identifier: identifier,
            rootNode: node
        )
        guard !names.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "GeneralNames is SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence"
            )
        }
        self.names = names
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard !self.names.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "GeneralNames is SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            for name in self.names {
                try coder.serialize(name)
            }
        }
    }
}

extension IETF.RFC.`5280`.CertificateIssuer {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.certificateIssuer
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-certificateIssuer, got \(certificateExtension.extnID)")
        }
        self = try Self(derEncoded: certificateExtension.extnValue.bytes)
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .critical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
