public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct RelativeDistinguishedName {
        public var attributes: [IETF.RFC.`5280`.AttributeTypeAndValue]

        public init(_ attributes: [IETF.RFC.`5280`.AttributeTypeAndValue]) {
            self.attributes = attributes
        }
    }
}

extension IETF.RFC.`5280`.RelativeDistinguishedName: Hashable {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        guard lhs.attributes.count == rhs.attributes.count else { return false }
        var remaining: [IETF.RFC.`5280`.AttributeTypeAndValue: Int] = [:]
        for attribute in lhs.attributes {
            remaining[attribute, default: 0] += 1
        }
        for attribute in rhs.attributes {
            guard let count = remaining[attribute] else { return false }
            if count == 1 {
                remaining.removeValue(forKey: attribute)
            } else {
                remaining[attribute] = count - 1
            }
        }
        return remaining.isEmpty
    }

    public func hash(into hasher: inout Hasher) {
        var combined = 0
        for attribute in self.attributes {
            combined ^= attribute.hashValue
        }
        hasher.combine(combined)
        hasher.combine(self.attributes.count)
    }
}

extension IETF.RFC.`5280`.RelativeDistinguishedName {
    public func matches(_ other: Self) -> Bool {
        self.relation(to: other) == .inside
    }

    func relation(to base: Self) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard self.attributes.count == base.attributes.count else { return .outside }
        if self.attributes.count == 1, let own = self.attributes.first, let base = base.attributes.first {
            return own.relation(to: base)
        }
        var unmatched = Dictionary(grouping: base.attributes, by: \.type)
        var result = IETF.RFC.`5280`.GeneralSubtree.Relation.inside
        for attribute in self.attributes {
            var candidates = unmatched[attribute.type] ?? []
            if let index = candidates.firstIndex(where: { attribute.matches($0) }) {
                candidates.remove(at: index)
                unmatched[attribute.type] = candidates
            } else if candidates.contains(where: { attribute.relation(to: $0) == .unclear }) {
                result = .unclear
            } else {
                return .outside
            }
        }
        return result
    }
}

extension IETF.RFC.`5280`.RelativeDistinguishedName: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .set
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        let attributes = try ISO.`8825`.`1`.DER.set(
            of: IETF.RFC.`5280`.AttributeTypeAndValue.self,
            identifier: identifier,
            rootNode: node
        )
        guard !attributes.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "RelativeDistinguishedName must contain at least one attribute")
        }
        self.attributes = attributes
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard !self.attributes.isEmpty else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "RelativeDistinguishedName must contain at least one attribute")
        }
        try coder.serializeSetOf(self.attributes, identifier: identifier)
    }
}
