public import Cardinal
public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct GeneralSubtree: Hashable {
        public var base: IETF.RFC.`5280`.GeneralName

        public var minimum: Cardinal

        public var maximum: Cardinal?

        public init(base: IETF.RFC.`5280`.GeneralName, minimum: Cardinal = .zero, maximum: Cardinal? = nil) {
            self.base = base
            self.minimum = minimum
            self.maximum = maximum
        }
    }
}

extension IETF.RFC.`5280`.GeneralSubtree {
    public var isRFC5280Conformant: Bool {
        self.minimum == .zero && self.maximum == nil
    }
}

extension IETF.RFC.`5280`.GeneralSubtree: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        self = try unknown.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            guard let location = nodes.next() else {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "GeneralSubtree is missing its GeneralName")
            }
            let base = try IETF.RFC.`5280`.GeneralName(derEncoded: location, unknown: unknown)
            let minimum = try IETF.RFC.`5280`.cardinal(
                try ISO.`8825`.`1`.DER.decodeDefault(
                    &nodes,
                    identifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific),
                    defaultValue: 0
                ) { (node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> Int in
                    try Int(derEncoded: node, withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific))
                },
                of: "BaseDistance"
            )
            let maximum: Cardinal? = try ISO.`8825`.`1`.DER.optionalImplicitlyTagged(
                &nodes,
                tag: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            ).map { (value: Int) throws(ISO.`8824`.`1`.Error) -> Cardinal in
                try IETF.RFC.`5280`.cardinal(value, of: "BaseDistance")
            }
            return Self(base: base, minimum: minimum, maximum: maximum)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        let minimum = try IETF.RFC.`5280`.integer(self.minimum, of: "BaseDistance")
        let maximum = try self.maximum.map { (value: Cardinal) throws(ISO.`8824`.`1`.Error) -> Int in
            try IETF.RFC.`5280`.integer(value, of: "BaseDistance")
        }
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.base)
            if minimum != 0 {
                try minimum.serialize(
                    into: &coder,
                    withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 0, tagClass: .contextSpecific)
                )
            }
            try coder.serializeOptionalImplicitlyTagged(
                maximum,
                withIdentifier: ISO.`8824`.`1`.Identifier(tagWithNumber: 1, tagClass: .contextSpecific)
            )
        }
    }
}
