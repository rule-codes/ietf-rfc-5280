internal import IETF_RFC_4518
public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct AttributeTypeAndValue: Hashable {
        public var type: ISO.`8824`.`1`.ObjectIdentifier

        public var value: ISO.`8825`.`1`.`Any`

        public init(type: ISO.`8824`.`1`.ObjectIdentifier, value: ISO.`8825`.`1`.`Any`) {
            self.type = type
            self.value = value
        }
    }
}

extension IETF.RFC.`5280`.AttributeTypeAndValue {
    public func directoryStringValue() throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.DirectoryString {
        try IETF.RFC.`5280`.DirectoryString(asn1Any: self.value)
    }
}

extension IETF.RFC.`5280`.AttributeTypeAndValue {
    public func matches(_ other: Self) -> Bool {
        self.relation(to: other) == .inside
    }

    func relation(to base: Self) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard self.type == base.type else { return .outside }
        guard self.value != base.value else { return .inside }
        guard let own = self.text, let base = base.text else { return .unclear }
        guard let isEqual = self.isEqual(own, base) else { return .unclear }
        return isEqual ? .inside : .outside
    }

    var mailbox: ISO.`8824`.`1`.IA5String {
        get throws(ISO.`8824`.`1`.Error) {
            guard let text = self.text else { return try ISO.`8824`.`1`.IA5String(asn1Any: self.value) }
            return try ISO.`8824`.`1`.IA5String(text)
        }
    }

    var text: String? {
        do throws(ISO.`8824`.`1`.Error) {
            return try self.directoryStringValue().text
        } catch {
            do throws(ISO.`8824`.`1`.Error) {
                return String(try ISO.`8824`.`1`.IA5String(asn1Any: self.value))
            } catch {
                return nil
            }
        }
    }

    private var keepsSpaces: Bool {
        self.type == ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.domainComponent
            || self.type == ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.emailAddress
    }

    private func isEqual(_ own: String, _ base: String) -> Bool? {
        guard own.utf8.allSatisfy(Self.isPrintableASCII), base.utf8.allSatisfy(Self.isPrintableASCII) else {
            guard !self.keepsSpaces else { return own.lowercased() == base.lowercased() }
            return Self.isPreparedEqual(own, base)
        }
        guard !self.keepsSpaces else {
            return own.utf8.elementsEqual(base.utf8) { Self.lowercased($0) == Self.lowercased($1) }
        }
        var own = own.utf8.drop { $0 == Self.space }
        var base = base.utf8.drop { $0 == Self.space }
        while let next = Self.next(of: &own) {
            guard next == Self.next(of: &base) else { return false }
        }
        return Self.next(of: &base) == nil
    }

    private static func isPreparedEqual(_ own: String, _ base: String) -> Bool? {
        let preparation = IETF.RFC.`4518`.Preparation(.caseIgnore)
        do throws(IETF.RFC.`3454`.Error) {
            let own = try preparation.prepare(own)
            return own.utf8.elementsEqual(try preparation.prepare(base).utf8)
        } catch {
            return nil
        }
    }

    private static func isPrintableASCII(_ unit: UInt8) -> Bool {
        (0x20...0x7E).contains(unit)
    }

    private static var space: UInt8 { 0x20 }

    private static func lowercased(_ letter: UInt8) -> UInt8 {
        (0x41...0x5A).contains(letter) ? letter | 0x20 : letter
    }

    private static func next(of text: inout Substring.UTF8View) -> UInt8? {
        guard let first = text.popFirst() else { return nil }
        guard first == Self.space else { return Self.lowercased(first) }
        text = text.drop { $0 == Self.space }
        return text.isEmpty ? nil : Self.space
    }
}

extension IETF.RFC.`5280`.AttributeTypeAndValue: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let type = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            guard let valueNode = nodes.next() else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "AttributeTypeAndValue is missing its value")
            }
            return Self(type: type, value: ISO.`8825`.`1`.`Any`(derEncoded: valueNode))
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.type)
            try coder.serialize(self.value)
        }
    }
}
