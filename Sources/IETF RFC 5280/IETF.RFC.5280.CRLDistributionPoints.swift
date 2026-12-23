public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct CRLDistributionPoints: Hashable {
        public var distributionPoints: [IETF.RFC.`5280`.DistributionPoint]

        public init(_ distributionPoints: [IETF.RFC.`5280`.DistributionPoint]) {
            self.distributionPoints = distributionPoints
        }
    }
}

extension IETF.RFC.`5280`.CRLDistributionPoints {
    public var isRFC5280Conformant: Bool {
        self.distributionPoints.allSatisfy(\.isRFC5280Conformant)
    }
}

extension IETF.RFC.`5280`.CRLDistributionPoints: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        let distributionPoints = try ISO.`8825`.`1`.DER.sequence(
            of: IETF.RFC.`5280`.DistributionPoint.self,
            identifier: identifier,
            rootNode: node
        )
        guard !distributionPoints.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "CRLDistributionPoints is SEQUENCE SIZE (1..MAX) OF DistributionPoint; got an empty sequence"
            )
        }
        self.distributionPoints = distributionPoints
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard !self.distributionPoints.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "CRLDistributionPoints is SEQUENCE SIZE (1..MAX) OF DistributionPoint; got an empty sequence"
            )
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            for distributionPoint in self.distributionPoints {
                try coder.serialize(distributionPoint)
            }
        }
    }
}

extension IETF.RFC.`5280`.CRLDistributionPoints {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.cRLDistributionPoints
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-cRLDistributionPoints, got \(certificateExtension.extnID)")
        }
        self = try Self(derEncoded: certificateExtension.extnValue.bytes)
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
