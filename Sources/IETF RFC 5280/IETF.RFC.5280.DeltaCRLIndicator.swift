public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct DeltaCRLIndicator: Hashable {
        public var baseCRLNumber: IETF.RFC.`5280`.CRLNumber

        public init(baseCRLNumber: IETF.RFC.`5280`.CRLNumber) {
            self.baseCRLNumber = baseCRLNumber
        }
    }
}

extension IETF.RFC.`5280`.DeltaCRLIndicator: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .integer
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self.baseCRLNumber = try IETF.RFC.`5280`.CRLNumber(derEncoded: node, withIdentifier: identifier)
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.baseCRLNumber.serialize(into: &coder, withIdentifier: identifier)
    }
}

extension IETF.RFC.`5280`.DeltaCRLIndicator {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.deltaCRLIndicator
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-deltaCRLIndicator, got \(certificateExtension.extnID)")
        }
        self = try Self(derEncoded: certificateExtension.extnValue.bytes)
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .critical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
