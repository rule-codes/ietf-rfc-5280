public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct EDIPartyName: Hashable {
        public var nameAssigner: IETF.RFC.`5280`.DirectoryString?
        public var partyName: IETF.RFC.`5280`.DirectoryString

        public init(nameAssigner: IETF.RFC.`5280`.DirectoryString? = nil, partyName: IETF.RFC.`5280`.DirectoryString) {
            self.nameAssigner = nameAssigner
            self.partyName = partyName
        }
    }
}

extension IETF.RFC.`5280`.EDIPartyName: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let nameAssigner = try ISO.`8825`.`1`.DER.optionalExplicitlyTagged(&nodes, tagNumber: 0, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.DirectoryString(derEncoded: node)
            }
            let partyName = try ISO.`8825`.`1`.DER.explicitlyTagged(&nodes, tagNumber: 1, tagClass: .contextSpecific) { node throws(ISO.`8824`.`1`.Error) in
                try IETF.RFC.`5280`.DirectoryString(derEncoded: node)
            }
            return Self(nameAssigner: nameAssigner, partyName: partyName)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let nameAssigner = self.nameAssigner {
                try coder.serialize(nameAssigner, explicitlyTaggedWithTagNumber: 0, tagClass: .contextSpecific)
            }
            try coder.serialize(self.partyName, explicitlyTaggedWithTagNumber: 1, tagClass: .contextSpecific)
        }
    }
}
