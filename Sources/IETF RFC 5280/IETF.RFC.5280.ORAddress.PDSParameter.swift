public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public struct PDSParameter: Hashable {
        public var printableString: ISO.`8824`.`1`.PrintableString?

        public var teletexString: ISO.`8824`.`1`.TeletexString?

        public init(
            printableString: ISO.`8824`.`1`.PrintableString? = nil,
            teletexString: ISO.`8824`.`1`.TeletexString? = nil
        ) {
            self.printableString = printableString
            self.teletexString = teletexString
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.PDSParameter: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .set
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.set(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let printable: ISO.`8824`.`1`.PrintableString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes)
            let teletex: ISO.`8824`.`1`.TeletexString? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(&nodes)
            return Self(printableString: printable, teletexString: teletex)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let printableString = self.printableString {
                try coder.serialize(printableString)
            }
            if let teletexString = self.teletexString {
                try coder.serialize(teletexString)
            }
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.PDSParameter {
    public var isRFC5280Conformant: Bool {
        IETF.RFC.`5280`.ORAddress.holds(self.printableString?.bytes, 1...30) && IETF.RFC.`5280`.ORAddress.holds(self.teletexString?.bytes, 1...30)
    }
}
