public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct AlgorithmIdentifier: Hashable, Sendable {
        public var algorithm: ISO.`8824`.ObjectIdentifier

        public var parameters: ISO.`8825`.`Any`?

        public init(algorithm: ISO.`8824`.ObjectIdentifier, parameters: ISO.`8825`.`Any`? = nil) {
            self.algorithm = algorithm
            self.parameters = parameters
        }
    }
}

extension IETF.RFC.`5280`.AlgorithmIdentifier: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let algorithm = try ISO.`8824`.ObjectIdentifier(derEncoded: &nodes)
            let parameters = nodes.next().map { ISO.`8825`.`Any`(derEncoded: $0) }
            return Self(algorithm: algorithm, parameters: parameters)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serialize(self.algorithm)
            if let parameters = self.parameters {
                try coder.serialize(parameters)
            }
        }
    }
}
