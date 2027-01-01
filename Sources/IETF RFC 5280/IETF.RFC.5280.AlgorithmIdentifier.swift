public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct AlgorithmIdentifier: Hashable {
        public var algorithm: ISO.`8824`.`1`.ObjectIdentifier

        public var parameters: ISO.`8825`.`1`.`Any`?

        public init(algorithm: ISO.`8824`.`1`.ObjectIdentifier, parameters: ISO.`8825`.`1`.`Any`? = nil) {
            self.algorithm = algorithm
            self.parameters = parameters
        }
    }
}

extension IETF.RFC.`5280`.AlgorithmIdentifier {
    static let unsigned: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 6, 36]
}

extension IETF.RFC.`5280`.AlgorithmIdentifier: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let algorithm = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            let parameters = nodes.next().map { ISO.`8825`.`1`.`Any`(derEncoded: $0) }
            return Self(algorithm: algorithm, parameters: parameters)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.algorithm)
            if let parameters = self.parameters {
                try coder.serialize(parameters)
            }
        }
    }
}
