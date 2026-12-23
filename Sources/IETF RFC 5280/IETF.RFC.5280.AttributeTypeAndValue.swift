public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct AttributeTypeAndValue: Hashable {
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

extension IETF.RFC.`5280`.AttributeTypeAndValue {
    static let emailAddress: ISO.`8824`.ObjectIdentifier = [1, 2, 840, 113549, 1, 9, 1]

    func relation(to base: Self) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard self.type == base.type else { return .outside }
        guard self.value != base.value else { return .inside }
        guard let own = self.text, let base = base.text else { return .unclear }
        return Self.prepared(own) == Self.prepared(base) ? .inside : .outside
    }

    var mailbox: ISO.`8824`.IA5String {
        get throws(ISO.`8824`.Error) {
            guard let text = self.text else { return try ISO.`8824`.IA5String(asn1Any: self.value) }
            return try ISO.`8824`.IA5String(text)
        }
    }

    var text: String? {
        do throws(ISO.`8824`.Error) {
            return String(try ISO.`8824`.IA5String(asn1Any: self.value))
        } catch {
            do throws(ISO.`8824`.Error) {
                return try self.directoryStringValue().text
            } catch {
                return nil
            }
        }
    }

    private static func prepared(_ text: String) -> String {
        text.uppercased().lowercased().split(separator: " ").joined(separator: " ")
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
