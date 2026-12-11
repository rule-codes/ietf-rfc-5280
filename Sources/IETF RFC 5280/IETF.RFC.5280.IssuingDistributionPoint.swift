public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct IssuingDistributionPoint: Hashable, Sendable {
        public var distributionPoint: IETF.RFC.`5280`.DistributionPoint.Name?

        public var onlyContainsUserCerts: Bool

        public var onlyContainsCACerts: Bool

        public var onlySomeReasons: IETF.RFC.`5280`.ReasonFlags?

        public var indirectCRL: Bool

        public var onlyContainsAttributeCerts: Bool

        public init(
            distributionPoint: IETF.RFC.`5280`.DistributionPoint.Name? = nil,
            onlyContainsUserCerts: Bool = false,
            onlyContainsCACerts: Bool = false,
            onlySomeReasons: IETF.RFC.`5280`.ReasonFlags? = nil,
            indirectCRL: Bool = false,
            onlyContainsAttributeCerts: Bool = false
        ) {
            self.distributionPoint = distributionPoint
            self.onlyContainsUserCerts = onlyContainsUserCerts
            self.onlyContainsCACerts = onlyContainsCACerts
            self.onlySomeReasons = onlySomeReasons
            self.indirectCRL = indirectCRL
            self.onlyContainsAttributeCerts = onlyContainsAttributeCerts
        }
    }
}

extension IETF.RFC.`5280`.IssuingDistributionPoint {
    public var isRFC5280Conformant: Bool {
        let exclusive = [
            self.onlyContainsUserCerts,
            self.onlyContainsCACerts,
            self.onlyContainsAttributeCerts,
        ]
        return exclusive.filter { $0 }.count <= 1
    }
}

extension IETF.RFC.`5280`.IssuingDistributionPoint: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    private static func decodeTaggedDefault(
        _ nodes: inout ISO.`8825`.Node.Collection.Iterator,
        tagNumber: UInt
    ) throws(ISO.`8824`.Error) -> Bool {
        let tag = ISO.`8824`.Identifier(tagWithNumber: tagNumber, tagClass: .contextSpecific)
        return try ISO.`8825`.DER.decodeDefault(&nodes, identifier: tag, defaultValue: false) { node throws(ISO.`8824`.Error) in
            try Bool(derEncoded: node, withIdentifier: tag)
        }
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let distributionPoint = try ISO.`8825`.DER.optionalExplicitlyTagged(
                &nodes,
                tagNumber: 0,
                tagClass: .contextSpecific
            ) { node throws(ISO.`8824`.Error) in
                try IETF.RFC.`5280`.DistributionPoint.Name(derEncoded: node)
            }
            let onlyContainsUserCerts = try Self.decodeTaggedDefault(&nodes, tagNumber: 1)
            let onlyContainsCACerts = try Self.decodeTaggedDefault(&nodes, tagNumber: 2)
            let onlySomeReasons: IETF.RFC.`5280`.ReasonFlags? = try ISO.`8825`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.Identifier(tagWithNumber: 3, tagClass: .contextSpecific)
            )
            let indirectCRL = try Self.decodeTaggedDefault(&nodes, tagNumber: 4)
            let onlyContainsAttributeCerts = try Self.decodeTaggedDefault(&nodes, tagNumber: 5)
            return Self(
                distributionPoint: distributionPoint,
                onlyContainsUserCerts: onlyContainsUserCerts,
                onlyContainsCACerts: onlyContainsCACerts,
                onlySomeReasons: onlySomeReasons,
                indirectCRL: indirectCRL,
                onlyContainsAttributeCerts: onlyContainsAttributeCerts
            )
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            if let distributionPoint = self.distributionPoint {
                try coder.serialize(distributionPoint, explicitlyTaggedWithTagNumber: 0, tagClass: .contextSpecific)
            }
            if self.onlyContainsUserCerts {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
            }
            if self.onlyContainsCACerts {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific))
            }
            try coder.serializeOptionalImplicitlyTagged(
                self.onlySomeReasons,
                withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 3, tagClass: .contextSpecific)
            )
            if self.indirectCRL {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 4, tagClass: .contextSpecific))
            }
            if self.onlyContainsAttributeCerts {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.Identifier(tagWithNumber: 5, tagClass: .contextSpecific))
            }
        }
    }
}

extension IETF.RFC.`5280`.IssuingDistributionPoint {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.issuingDistributionPoint
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-issuingDistributionPoint, got \(certificateExtension.extnID)")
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
