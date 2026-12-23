public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct SubjectPublicKeyInfo: Hashable {
        public var algorithm: IETF.RFC.`5280`.AlgorithmIdentifier

        public var subjectPublicKey: ISO.`8824`.`1`.BitString

        public init(algorithm: IETF.RFC.`5280`.AlgorithmIdentifier, subjectPublicKey: ISO.`8824`.`1`.BitString) {
            self.algorithm = algorithm
            self.subjectPublicKey = subjectPublicKey
        }
    }
}

extension IETF.RFC.`5280`.SubjectPublicKeyInfo: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let algorithm = try IETF.RFC.`5280`.AlgorithmIdentifier(derEncoded: &nodes)
            let subjectPublicKey = try ISO.`8824`.`1`.BitString(derEncoded: &nodes)
            return Self(algorithm: algorithm, subjectPublicKey: subjectPublicKey)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.algorithm)
            try coder.serialize(self.subjectPublicKey)
        }
    }
}
