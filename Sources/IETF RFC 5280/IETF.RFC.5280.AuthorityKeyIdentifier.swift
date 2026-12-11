public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct AuthorityKeyIdentifier: Hashable, Sendable {
        public var keyIdentifier: ISO.`8824`.OctetString?

        public var authorityCertIssuer: [IETF.RFC.`5280`.GeneralName]?

        public var authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber?

        public init(
            keyIdentifier: ISO.`8824`.OctetString? = nil,
            authorityCertIssuer: [IETF.RFC.`5280`.GeneralName]? = nil,
            authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber? = nil
        ) {
            self.keyIdentifier = keyIdentifier
            self.authorityCertIssuer = authorityCertIssuer
            self.authorityCertSerialNumber = authorityCertSerialNumber
        }
    }
}

extension IETF.RFC.`5280`.AuthorityKeyIdentifier: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let keyIdentifier: ISO.`8824`.OctetString? = try ISO.`8825`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            )
            let authorityCertIssuer = try ISO.`8825`.DER.optionalImplicitlyTagged(&nodes, tagNumber: 1, tagClass: .contextSpecific) {
                (node: ISO.`8825`.Node) throws(ISO.`8824`.Error) -> [IETF.RFC.`5280`.GeneralName] in
                try ISO.`8825`.DER.sequence(
                    of: IETF.RFC.`5280`.GeneralName.self,
                    identifier: ISO.`8824`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific),
                    rootNode: node
                )
            }
            guard authorityCertIssuer.map({ !$0.isEmpty }) ?? true else {
                throw ISO.`8824`.Error.invalidASN1Object(reason: "authorityCertIssuer is GeneralNames, SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence")
            }
            let authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber? = try ISO.`8825`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific)
            )
            return Self(
                keyIdentifier: keyIdentifier,
                authorityCertIssuer: authorityCertIssuer,
                authorityCertSerialNumber: authorityCertSerialNumber
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        guard self.authorityCertIssuer.map({ !$0.isEmpty }) ?? true else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "authorityCertIssuer is GeneralNames, SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serializeOptionalImplicitlyTagged(
                self.keyIdentifier,
                withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            )
            if let authorityCertIssuer = self.authorityCertIssuer {
                try coder.appendConstructedNode(identifier: ISO.`8824`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
                    for name in authorityCertIssuer {
                        try coder.serialize(name)
                    }
                }
            }
            try coder.serializeOptionalImplicitlyTagged(
                self.authorityCertSerialNumber,
                withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific)
            )
        }
    }
}

extension IETF.RFC.`5280`.AuthorityKeyIdentifier {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-authorityKeyIdentifier, got \(certificateExtension.extnID)")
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
