public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct Name: Hashable {
        public var rdnSequence: [IETF.RFC.`5280`.RelativeDistinguishedName]

        public init(_ rdnSequence: [IETF.RFC.`5280`.RelativeDistinguishedName]) {
            self.rdnSequence = rdnSequence
        }
    }
}

extension IETF.RFC.`5280`.Name {
    public var isEmpty: Bool {
        self.rdnSequence.isEmpty
    }
}

extension IETF.RFC.`5280`.Name {
    func relation(to base: Self) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard self.rdnSequence.count >= base.rdnSequence.count else { return .outside }
        var result = IETF.RFC.`5280`.GeneralSubtree.Relation.inside
        for (own, base) in zip(self.rdnSequence, base.rdnSequence) {
            switch own.relation(to: base) {
            case .inside: continue
            case .outside: return .outside
            case .unclear: result = .unclear
            }
        }
        return result
    }
}

extension IETF.RFC.`5280`.Name: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self.rdnSequence = try ISO.`8825`.DER.sequence(
            of: IETF.RFC.`5280`.RelativeDistinguishedName.self,
            identifier: identifier,
            rootNode: node
        )
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            for rdn in self.rdnSequence {
                try coder.serialize(rdn)
            }
        }
    }
}
