public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct DistributionPoint: Hashable {
        public var distributionPoint: IETF.RFC.`5280`.DistributionPoint.Name?

        public var reasons: IETF.RFC.`5280`.ReasonFlags?

        public var cRLIssuer: [IETF.RFC.`5280`.GeneralName]?

        public init(
            distributionPoint: IETF.RFC.`5280`.DistributionPoint.Name? = nil,
            reasons: IETF.RFC.`5280`.ReasonFlags? = nil,
            cRLIssuer: [IETF.RFC.`5280`.GeneralName]? = nil
        ) {
            self.distributionPoint = distributionPoint
            self.reasons = reasons
            self.cRLIssuer = cRLIssuer
        }
    }
}

extension IETF.RFC.`5280`.DistributionPoint {
    public var isRFC5280Conformant: Bool {
        if case .nameRelativeToCRLIssuer = self.distributionPoint {
            return false
        }
        guard self.distributionPoint?.isListLocation ?? true else { return false }
        guard let cRLIssuer = self.cRLIssuer else { return true }
        return !cRLIssuer.isEmpty
            && cRLIssuer.allSatisfy { name in
                if case .directoryName(let issuer) = name { return !issuer.isEmpty }
                return false
            }
    }
}

extension IETF.RFC.`5280`.DistributionPoint: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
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
            let reasons = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: 1, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.ReasonFlags(derEncoded: node, withIdentifier: node.identifier, unknown: unknown)
            }
            let cRLIssuer = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(
                &nodes,
                tagNumber: 2,
                tagClass: .contextSpecific
            ) { (node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> [IETF.RFC.`5280`.GeneralName] in
                try unknown.elements(of: node, identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific)) { node throws(ISO.`8824`.`1`.Error) in
                    try IETF.RFC.`5280`.GeneralName(derEncoded: node, unknown: unknown)
                }
            }
            guard distributionPoint != nil || cRLIssuer != nil else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(
                    reason: "A DistributionPoint must contain distributionPoint or cRLIssuer; reasons alone is forbidden"
                )
            }
            guard cRLIssuer.map({ !$0.isEmpty }) ?? true else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "cRLIssuer is GeneralNames, SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence")
            }
            return Self(distributionPoint: distributionPoint, reasons: reasons, cRLIssuer: cRLIssuer)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard self.distributionPoint != nil || self.cRLIssuer != nil else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "A DistributionPoint must contain distributionPoint or cRLIssuer; reasons alone is forbidden"
            )
        }
        guard self.cRLIssuer.map({ !$0.isEmpty }) ?? true else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "cRLIssuer is GeneralNames, SEQUENCE SIZE (1..MAX) OF GeneralName; got an empty sequence")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let distributionPoint = self.distributionPoint {
                try coder.serialize(distributionPoint, explicitlyTaggedWithTagNumber: 0, tagClass: .contextSpecific)
            }
            try coder.serializeOptionalImplicitlyTagged(
                self.reasons,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            )
            if let cRLIssuer = self.cRLIssuer {
                try coder.appendConstructedNode(
                    identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 2, tagClass: .contextSpecific)
                ) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                    for name in cRLIssuer {
                        try coder.serialize(name)
                    }
                }
            }
        }
    }
}
