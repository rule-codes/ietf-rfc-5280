public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct OtherName: Hashable {
        public var typeID: ISO.`8824`.`1`.ObjectIdentifier

        public var value: ISO.`8825`.`1`.`Any`

        public init(typeID: ISO.`8824`.`1`.ObjectIdentifier, value: ISO.`8825`.`1`.`Any`) {
            self.typeID = typeID
            self.value = value
        }
    }
}

extension IETF.RFC.`5280`.OtherName: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let typeID = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            let value = try ISO.`8825`.`1`.DER.explicitlyTagged(&nodes, tagNumber: 0, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                ISO.`8825`.`1`.`Any`(derEncoded: node)
            }
            return Self(typeID: typeID, value: value)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.typeID)
            try coder.serialize(self.value, explicitlyTaggedWithTagNumber: 0, tagClass: .contextSpecific)
        }
    }
}

extension IETF.RFC.`5280`.OtherName {
    static let smtpUTF8Mailbox: ISO.`8824`.`1`.ObjectIdentifier = [1, 3, 6, 1, 5, 5, 7, 8, 9]

    var mailbox: String? {
        guard self.typeID == Self.smtpUTF8Mailbox else { return nil }
        do throws(ISO.`8824`.`1`.Error) {
            return String(try ISO.`8824`.`1`.UTF8String(asn1Any: self.value))
        } catch {
            return nil
        }
    }
}
