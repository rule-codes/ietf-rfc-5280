public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct PolicyQualifierInfo: Hashable {
        public var policyQualifierID: ISO.`8824`.`1`.ObjectIdentifier

        public var qualifier: ISO.`8825`.`1`.`Any`

        public init(policyQualifierID: ISO.`8824`.`1`.ObjectIdentifier, qualifier: ISO.`8825`.`1`.`Any`) {
            self.policyQualifierID = policyQualifierID
            self.qualifier = qualifier
        }
    }
}

extension IETF.RFC.`5280`.PolicyQualifierInfo {
    public func cpsURI() throws(ISO.`8824`.`1`.Error) -> ISO.`8824`.`1`.IA5String {
        try ISO.`8824`.`1`.IA5String(asn1Any: self.qualifier)
    }

    public func userNotice() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.UserNotice {
        try IETF.RFC.`5280`.UserNotice(asn1Any: self.qualifier)
    }

    public var isRFC5280Conformant: Bool {
        self.policyQualifierID == IETF.RFC.`5280`.PolicyQualifierInfo.ID.cps
            || self.policyQualifierID == IETF.RFC.`5280`.PolicyQualifierInfo.ID.unotice
    }
}

extension IETF.RFC.`5280`.PolicyQualifierInfo {
    func holdsConformantValue() throws(ISO.`8824`.`1`.Error) -> Bool {
        switch self.policyQualifierID {
        case IETF.RFC.`5280`.PolicyQualifierInfo.ID.cps:
            return IETF.RFC.`5280`.GeneralName.uri(try self.cpsURI()) != nil

        case IETF.RFC.`5280`.PolicyQualifierInfo.ID.unotice:
            return try self.userNotice().explicitText?.isRFC5280Conformant ?? true

        default:
            return true
        }
    }
}

extension IETF.RFC.`5280`.PolicyQualifierInfo: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let policyQualifierID = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            guard let qualifierNode = nodes.next() else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "PolicyQualifierInfo is missing its qualifier")
            }
            return Self(policyQualifierID: policyQualifierID, qualifier: ISO.`8825`.`1`.`Any`(derEncoded: qualifierNode))
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.policyQualifierID)
            try coder.serialize(self.qualifier)
        }
    }
}
