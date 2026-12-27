public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public struct UnformattedPostalAddress: Hashable {
        public var printableAddress: [ISO.`8824`.`1`.PrintableString]?

        public var teletexString: ISO.`8824`.`1`.TeletexString?

        public init(
            printableAddress: [ISO.`8824`.`1`.PrintableString]? = nil,
            teletexString: ISO.`8824`.`1`.TeletexString? = nil
        ) {
            self.printableAddress = printableAddress
            self.teletexString = teletexString
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.UnformattedPostalAddress: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .set
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.set(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let lines = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes, tagNumber: ISO.`8824`.`1`.Identifier.sequence.tagNumber, tagClass: .universal) { node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8825`.`1`.DER.sequence(of: ISO.`8824`.`1`.PrintableString.self, identifier: .sequence, rootNode: node)
            }
            let teletex: ISO.`8824`.`1`.TeletexString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes)
            return Self(printableAddress: lines, teletexString: teletex)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let printableAddress = self.printableAddress {
                try coder.serializeSequenceOf(printableAddress)
            }
            if let teletexString = self.teletexString {
                try coder.serialize(teletexString)
            }
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.UnformattedPostalAddress {
    public var isRFC5280Conformant: Bool {
        IETF.RFC.`5280`.ORAddress.holds(self.teletexString?.bytes, 1...180)
            && self.printableAddress.map { (1...6).contains($0.count) && $0.allSatisfy { (1...30).contains($0.bytes.count) } } ?? true
    }
}
