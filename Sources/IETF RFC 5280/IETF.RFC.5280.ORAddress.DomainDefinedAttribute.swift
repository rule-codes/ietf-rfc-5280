public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public struct DomainDefinedAttribute<Text: Hashable & ISO.`8825`.`1`.DER.ImplicitlyTaggable>: Hashable {
        public var type: Text

        public var value: Text

        public init(
            type: Text,
            value: Text
        ) {
            self.type = type
            self.value = value
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute: ISO.`8825`.`1`.DER.ImplicitlyTaggable where Text.ASN1Failure == ISO.`8824`.`1`.Error {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let type = try Text(derEncoded: &nodes)
            let value = try Text(derEncoded: &nodes)
            return Self(type: type, value: value)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.type)
            try coder.serialize(self.value)
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute where Text == ISO.`8824`.`1`.PrintableString {
    public var isRFC5280Conformant: Bool {
        (1...8).contains(self.type.bytes.count) && (1...128).contains(self.value.bytes.count)
    }
}

extension IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute where Text == ISO.`8824`.`1`.TeletexString {
    public var isRFC5280Conformant: Bool {
        (1...8).contains(self.type.bytes.count) && (1...128).contains(self.value.bytes.count)
    }
}

extension IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute: ISO.`8825`.`1`.DER.Parseable where Text.ASN1Failure == ISO.`8824`.`1`.Error {}

extension IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute: ISO.`8825`.`1`.DER.Serializable where Text.ASN1Failure == ISO.`8824`.`1`.Error {}

extension IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute: Sendable where Text: Sendable {}
