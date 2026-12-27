public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct AuthorityKeyIdentifier: Hashable {
        public var keyIdentifier: ISO.`8824`.`1`.OctetString?

        public var authorityCertIssuer: [IETF.RFC.`5280`.GeneralName]?

        public var authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber?

        public init(
            keyIdentifier: ISO.`8824`.`1`.OctetString? = nil,
            authorityCertIssuer: [IETF.RFC.`5280`.GeneralName]? = nil,
            authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber? = nil
        ) {
            self.keyIdentifier = keyIdentifier
            self.authorityCertIssuer = authorityCertIssuer
            self.authorityCertSerialNumber = authorityCertSerialNumber
        }
    }
}

extension IETF.RFC.`5280`.AuthorityKeyIdentifier {
    public var isRFC5280Conformant: Bool {
        self.keyIdentifier != nil && (self.authorityCertIssuer == nil) == (self.authorityCertSerialNumber == nil)
    }
}

extension IETF.RFC.`5280`.AuthorityKeyIdentifier: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let keyIdentifier: ISO.`8824`.`1`.OctetString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            )
            let authorityCertIssuer = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: 1, tagClass: .contextSpecific) {
                (node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> [IETF.RFC.`5280`.GeneralName] in
                try unknown.elements(of: node, identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)) { node throws(ISO.`8824`.`1`.Error) in
                    try IETF.RFC.`5280`.GeneralName(derEncoded: node, unknown: unknown)
                }
            }
            guard authorityCertIssuer.map({ !$0.isEmpty }) ?? true else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "authorityCertIssuer is GeneralNames, SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence")
            }
            let authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific)
            )
            return Self(
                keyIdentifier: keyIdentifier,
                authorityCertIssuer: authorityCertIssuer,
                authorityCertSerialNumber: authorityCertSerialNumber
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard self.authorityCertIssuer.map({ !$0.isEmpty }) ?? true else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "authorityCertIssuer is GeneralNames, SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serializeOptionalImplicitlyTagged(
                self.keyIdentifier,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            )
            if let authorityCertIssuer = self.authorityCertIssuer {
                try coder.appendConstructedNode(identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)) {
                    (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    for name in authorityCertIssuer {
                        try coder.serialize(name)
                    }
                }
            }
            try coder.serializeOptionalImplicitlyTagged(
                self.authorityCertSerialNumber,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific)
            )
        }
    }
}

extension IETF.RFC.`5280`.AuthorityKeyIdentifier {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-authorityKeyIdentifier, got \(certificateExtension.extnID)")
        }
        self = try Self(
            derEncoded: try ISO.`8825`.`1`.DER.parse(certificateExtension.extnValue.bytes),
            withIdentifier: Self.defaultIdentifier,
            unknown: IETF.RFC.`5280`.UnknownElements(certificateExtension)
        )
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
