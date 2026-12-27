public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct Attribute {
        public var type: ISO.`8824`.`1`.ObjectIdentifier

        public var values: [ISO.`8825`.`1`.`Any`]

        public init(type: ISO.`8824`.`1`.ObjectIdentifier, values: [ISO.`8825`.`1`.`Any`]) {
            self.type = type
            self.values = values
        }
    }
}

extension IETF.RFC.`5280`.Attribute: Hashable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.type == rhs.type && lhs.values.isPermutation(of: rhs.values)
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(self.type)
        var combined = 0
        for value in self.values {
            combined ^= value.hashValue
        }
        hasher.combine(combined)
        hasher.combine(self.values.count)
    }
}

extension IETF.RFC.`5280`.Attribute: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let type = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            guard let valuesNode = nodes.next() else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Attribute is missing its values")
            }
            let values = try ISO.`8825`.`1`.DER.set(
                of: ISO.`8825`.`1`.`Any`.self,
                identifier: .set,
                rootNode: valuesNode
            )
            return Self(type: type, values: values)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.type)
            try coder.serializeSetOf(self.values, identifier: .set)
        }
    }
}
