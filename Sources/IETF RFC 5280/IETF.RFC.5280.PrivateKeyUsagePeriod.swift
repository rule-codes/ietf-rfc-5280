public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct PrivateKeyUsagePeriod: Hashable {
        public var notBefore: ISO.`8824`.`1`.GeneralizedTime?

        public var notAfter: ISO.`8824`.`1`.GeneralizedTime?

        public init(notBefore: ISO.`8824`.`1`.GeneralizedTime? = nil, notAfter: ISO.`8824`.`1`.GeneralizedTime? = nil) {
            self.notBefore = notBefore
            self.notAfter = notAfter
        }
    }
}

extension IETF.RFC.`5280`.PrivateKeyUsagePeriod: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let notBefore: ISO.`8824`.`1`.GeneralizedTime? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            )
            let notAfter: ISO.`8824`.`1`.GeneralizedTime? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            )
            guard notBefore != nil || notAfter != nil else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "PrivateKeyUsagePeriod must contain at least one of notBefore and notAfter")
            }
            return Self(notBefore: notBefore, notAfter: notAfter)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard self.notBefore != nil || self.notAfter != nil else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "PrivateKeyUsagePeriod must contain at least one of notBefore and notAfter")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serializeOptionalImplicitlyTagged(
                self.notBefore,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
            )
            try coder.serializeOptionalImplicitlyTagged(
                self.notAfter,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            )
        }
    }
}

extension IETF.RFC.`5280`.PrivateKeyUsagePeriod {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.privateKeyUsagePeriod
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-privateKeyUsagePeriod, got \(certificateExtension.extnID)")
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
