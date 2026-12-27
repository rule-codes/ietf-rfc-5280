public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct AccessDescription: Hashable {
        public var accessMethod: ISO.`8824`.`1`.ObjectIdentifier

        public var accessLocation: IETF.RFC.`5280`.GeneralName

        public init(accessMethod: ISO.`8824`.`1`.ObjectIdentifier, accessLocation: IETF.RFC.`5280`.GeneralName) {
            self.accessMethod = accessMethod
            self.accessLocation = accessLocation
        }
    }
}

extension IETF.RFC.`5280`.AccessDescription: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let accessMethod = try ISO.`8824`.`1`.ObjectIdentifier(derEncoded: &nodes)
            guard let location = nodes.next() else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "AccessDescription is missing its GeneralName")
            }
            let accessLocation = try IETF.RFC.`5280`.GeneralName(derEncoded: location, unknown: unknown)
            return Self(accessMethod: accessMethod, accessLocation: accessLocation)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.accessMethod)
            try coder.serialize(self.accessLocation)
        }
    }
}
