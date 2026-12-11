public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct AttributeTypeAndValue: Hashable, Sendable {
        public var type: ISO.`8824`.ObjectIdentifier

        public var value: ISO.`8825`.`Any`

        public init(type: ISO.`8824`.ObjectIdentifier, value: ISO.`8825`.`Any`) {
            self.type = type
            self.value = value
        }
    }
}

extension IETF.RFC.`5280`.AttributeTypeAndValue {
    public func directoryStringValue() throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.DirectoryString {
        try IETF.RFC.`5280`.DirectoryString(asn1Any: self.value)
    }
}

extension IETF.RFC.`5280`.AttributeTypeAndValue: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let type = try ISO.`8824`.ObjectIdentifier(derEncoded: &nodes)
            guard let valueNode = nodes.next() else {
                throw ISO.`8824`.Error.invalidASN1Object(reason: "AttributeTypeAndValue is missing its value")
            }
            return Self(type: type, value: ISO.`8825`.`Any`(derEncoded: valueNode))
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serialize(self.type)
            try coder.serialize(self.value)
        }
    }
}
