public import ISO_8824_1
public import ISO_8825_1
import Product_Macro

extension IETF.RFC.`5280` {
    @Memberwise
    @frozen public struct IssuingDistributionPoint: Hashable {
        public var distributionPoint: IETF.RFC.`5280`.DistributionPoint.Name?

        public var onlyContainsUserCerts: Bool = false

        public var onlyContainsCACerts: Bool = false

        public var onlySomeReasons: IETF.RFC.`5280`.ReasonFlags?

        public var indirectCRL: Bool = false

        public var onlyContainsAttributeCerts: Bool = false
    }
}

extension IETF.RFC.`5280`.IssuingDistributionPoint {
    public var isRFC5280Conformant: Bool {
        if self.onlyContainsAttributeCerts { return false }
        guard self.distributionPoint?.isListLocation ?? true else { return false }
        if self.onlyContainsUserCerts, self.onlyContainsCACerts { return false }
        return self.onlyContainsUserCerts || self.onlyContainsCACerts || self.indirectCRL
            || self.distributionPoint != nil || self.onlySomeReasons != nil
    }
}

extension IETF.RFC.`5280`.IssuingDistributionPoint: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    private static func decodeTaggedDefault(
        _ nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator,
        tagNumber: UInt
    ) throws(ISO.`8824`.`1`.Error) -> Bool {
        let tag = ISO.`8824`.`1`.Identifier(tagWithNumber: tagNumber, tagClass: .contextSpecific)
        return try ISO.`8825`.`1`.DER.decodeDefault(&nodes, identifier: tag, defaultValue: false) { node throws(ISO.`8824`.`1`.Error) in
            try Bool(derEncoded: node, withIdentifier: tag)
        }
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let name = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(
                &nodes,
                tagNumber: 0,
                tagClass: .contextSpecific
            ) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.DistributionPoint.Name.read(node, unknown: unknown)
            }
            let distributionPoint = name.flatMap { $0 }
            let onlyContainsUserCerts = try Self.decodeTaggedDefault(&nodes, tagNumber: 1)
            let onlyContainsCACerts = try Self.decodeTaggedDefault(&nodes, tagNumber: 2)
            let onlySomeReasons = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: 3, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.ReasonFlags(derEncoded: node, withIdentifier: node.identifier, unknown: unknown)
            }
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

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let distributionPoint = self.distributionPoint {
                try coder.serialize(distributionPoint, explicitlyTaggedWithTagNumber: 0, tagClass: .contextSpecific)
            }
            if self.onlyContainsUserCerts {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific))
            }
            if self.onlyContainsCACerts {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific))
            }
            try coder.serializeOptionalImplicitlyTagged(
                self.onlySomeReasons,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 3, tagClass: .contextSpecific)
            )
            if self.indirectCRL {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 4, tagClass: .contextSpecific))
            }
            if self.onlyContainsAttributeCerts {
                try true.serialize(into: &coder, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 5, tagClass: .contextSpecific))
            }
        }
    }
}

extension IETF.RFC.`5280`.IssuingDistributionPoint {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.issuingDistributionPoint
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-issuingDistributionPoint, got \(certificateExtension.extnID)")
        }
        self = try Self(
            derEncoded: try ISO.`8825`.`1`.DER.parse(certificateExtension.extnValue.bytes),
            withIdentifier: Self.defaultIdentifier,
            unknown: IETF.RFC.`5280`.UnknownElements(certificateExtension)
        )
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .critical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
