public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public struct PresentationAddress: Hashable {
        public var pSelector: ISO.`8824`.`1`.OctetString?

        public var sSelector: ISO.`8824`.`1`.OctetString?

        public var tSelector: ISO.`8824`.`1`.OctetString?

        public var networkAddresses: [ISO.`8824`.`1`.OctetString]

        public init(
            pSelector: ISO.`8824`.`1`.OctetString? = nil,
            sSelector: ISO.`8824`.`1`.OctetString? = nil,
            tSelector: ISO.`8824`.`1`.OctetString? = nil,
            networkAddresses: [ISO.`8824`.`1`.OctetString]
        ) {
            self.pSelector = pSelector
            self.sSelector = sSelector
            self.tSelector = tSelector
            self.networkAddresses = networkAddresses
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.PresentationAddress: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let pSelector = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(&nodes, tagNumber: 0, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8824`.`1`.OctetString(derEncoded: node)
            }
            let sSelector = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(&nodes, tagNumber: 1, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8824`.`1`.OctetString(derEncoded: node)
            }
            let tSelector = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(&nodes, tagNumber: 2, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8824`.`1`.OctetString(derEncoded: node)
            }
            let addresses = try ISO.`8825`.`1`.DER.explicitlyTagged(&nodes, tagNumber: 3, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try ISO.`8825`.`1`.DER.set(of: ISO.`8824`.`1`.OctetString.self, identifier: .set, rootNode: node)
            }
            return Self(pSelector: pSelector, sSelector: sSelector, tSelector: tSelector, networkAddresses: addresses)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let pSelector = self.pSelector {
                try coder.serialize(pSelector, explicitlyTaggedWithTagNumber: 0, tagClass: .contextSpecific)
            }
            if let sSelector = self.sSelector {
                try coder.serialize(sSelector, explicitlyTaggedWithTagNumber: 1, tagClass: .contextSpecific)
            }
            if let tSelector = self.tSelector {
                try coder.serialize(tSelector, explicitlyTaggedWithTagNumber: 2, tagClass: .contextSpecific)
            }
            try coder.serialize(explicitlyTaggedWithTagNumber: 3, tagClass: .contextSpecific) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
                try coder.serializeSetOf(self.networkAddresses)
            }
        }
    }
}
