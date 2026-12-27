public import Cardinal
public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.ORAddress {
    @frozen public struct TerminalType: Hashable {
        public var number: Cardinal

        public init(_ number: Cardinal) {
            self.number = number
        }
    }
}

extension IETF.RFC.`5280`.ORAddress.TerminalType {
    public static var telex: Self {
        Self(3)
    }

    public static var teletex: Self {
        Self(4)
    }

    public static var g3Facsimile: Self {
        Self(5)
    }

    public static var g4Facsimile: Self {
        Self(6)
    }

    public static var ia5Terminal: Self {
        Self(7)
    }

    public static var videotex: Self {
        Self(8)
    }
}

extension IETF.RFC.`5280`.ORAddress.TerminalType: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        self.number = try IETF.RFC.`5280`.cardinal(try Int(derEncoded: node), of: "TerminalType")
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        try coder.serialize(IETF.RFC.`5280`.integer(self.number, of: "TerminalType"))
    }
}
