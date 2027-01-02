public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct ORAddress: Hashable {
        public var standardAttributes: IETF.RFC.`5280`.ORAddress.StandardAttributes

        public var domainDefinedAttributes: [IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute<ISO.`8824`.`1`.PrintableString>]?

        public var extensionAttributes: [IETF.RFC.`5280`.ORAddress.ExtensionAttribute]?

        public init(
            standardAttributes: IETF.RFC.`5280`.ORAddress.StandardAttributes,
            domainDefinedAttributes: [IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute<ISO.`8824`.`1`.PrintableString>]? = nil,
            extensionAttributes: [IETF.RFC.`5280`.ORAddress.ExtensionAttribute]? = nil
        ) {
            self.standardAttributes = standardAttributes
            self.domainDefinedAttributes = domainDefinedAttributes
            self.extensionAttributes = extensionAttributes
        }
    }
}

extension IETF.RFC.`5280`.ORAddress: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let standard = try IETF.RFC.`5280`.ORAddress.StandardAttributes(derEncoded: &nodes)
            let domainDefined = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: ISO.`8824`.`1`.Identifier.sequence.tagNumber, tagClass: .universal) {
                node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8825`.`1`.DER.sequence(of: IETF.RFC.`5280`.ORAddress.DomainDefinedAttribute<ISO.`8824`.`1`.PrintableString>.self, identifier: .sequence, rootNode: node)
            }
            let extensions = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: ISO.`8824`.`1`.Identifier.set.tagNumber, tagClass: .universal) { node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8825`.`1`.DER.set(of: IETF.RFC.`5280`.ORAddress.ExtensionAttribute.self, identifier: .set, rootNode: node)
            }
            return Self(standardAttributes: standard, domainDefinedAttributes: domainDefined, extensionAttributes: extensions)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.standardAttributes)
            if let domainDefinedAttributes = self.domainDefinedAttributes {
                try coder.serializeSequenceOf(domainDefinedAttributes)
            }
            if let extensionAttributes = self.extensionAttributes {
                try coder.serializeSetOf(extensionAttributes)
            }
        }
    }
}

extension IETF.RFC.`5280`.ORAddress {
    public static func == (lhs: Self, rhs: Self) -> Bool {
        lhs.standardAttributes == rhs.standardAttributes
            && lhs.domainDefinedAttributes == rhs.domainDefinedAttributes
            && lhs.extensionAttributes.map { own in rhs.extensionAttributes.map { own.isPermutation(of: $0) } ?? false }
                ?? (rhs.extensionAttributes == nil)
    }

    public func hash(into hasher: inout Hasher) {
        hasher.combine(self.standardAttributes)
        hasher.combine(self.domainDefinedAttributes)
        hasher.combine(self.extensionAttributes.map { $0.reduce(0) { $0 ^ $1.hashValue } })
    }
}

extension IETF.RFC.`5280`.ORAddress {
    public var isRFC5280Conformant: Bool {
        self.standardAttributes.isRFC5280Conformant
            && self.domainDefinedAttributes.map { (1...4).contains($0.count) && $0.allSatisfy { $0.isRFC5280Conformant } } ?? true
            && self.extensionAttributes.map { (1...256).contains($0.count) && $0.allSatisfy { $0.isRFC5280Conformant } } ?? true
    }

    static func holds(_ bytes: ArraySlice<UInt8>?, _ limit: ClosedRange<Int>) -> Bool {
        bytes.map { limit.contains($0.count) } ?? true
    }
}
