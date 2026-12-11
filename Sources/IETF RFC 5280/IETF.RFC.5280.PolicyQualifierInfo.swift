public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct PolicyQualifierInfo: Hashable, Sendable {
        public var policyQualifierID: ISO.`8824`.ObjectIdentifier

        public var qualifier: ISO.`8825`.`Any`

        public init(policyQualifierID: ISO.`8824`.ObjectIdentifier, qualifier: ISO.`8825`.`Any`) {
            self.policyQualifierID = policyQualifierID
            self.qualifier = qualifier
        }
    }
}

extension IETF.RFC.`5280`.PolicyQualifierInfo {
    public func cpsURI() throws(ISO.`8824`.Error) -> ISO.`8824`.IA5String {
        try ISO.`8824`.IA5String(asn1Any: self.qualifier)
    }

    public func userNotice() throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.UserNotice {
        try IETF.RFC.`5280`.UserNotice(asn1Any: self.qualifier)
    }

    public var isRFC5280Conformant: Bool {
        self.policyQualifierID == IETF.RFC.`5280`.PolicyQualifierInfo.ID.cps
            || self.policyQualifierID == IETF.RFC.`5280`.PolicyQualifierInfo.ID.unotice
    }
}

extension IETF.RFC.`5280`.PolicyQualifierInfo: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let policyQualifierID = try ISO.`8824`.ObjectIdentifier(derEncoded: &nodes)
            guard let qualifierNode = nodes.next() else {
                throw ISO.`8824`.Error.invalidASN1Object(reason: "PolicyQualifierInfo is missing its qualifier")
            }
            return Self(policyQualifierID: policyQualifierID, qualifier: ISO.`8825`.`Any`(derEncoded: qualifierNode))
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serialize(self.policyQualifierID)
            try coder.serialize(self.qualifier)
        }
    }
}
