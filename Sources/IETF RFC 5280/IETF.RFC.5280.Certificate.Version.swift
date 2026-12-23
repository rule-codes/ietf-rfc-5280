public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.Certificate {
    @frozen public struct Version: Hashable, RawRepresentable, Comparable {
        public var rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`5280`.Certificate.Version {
    public static let v1 = Self(rawValue: 0)

    public static let v2 = Self(rawValue: 1)

    public static let v3 = Self(rawValue: 2)

    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.rawValue < rhs.rawValue
    }
}

extension IETF.RFC.`5280`.Certificate.Version: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .integer
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self.init(rawValue: try Int(derEncoded: node, withIdentifier: identifier))
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        let value = self.rawValue
        try value.serialize(into: &coder, withIdentifier: identifier)
    }
}

extension IETF.RFC.`5280`.Certificate.Version: CustomStringConvertible {
    public var description: String {
        switch self.rawValue {
        case 0: "v1"
        case 1: "v2"
        case 2: "v3"
        case let raw: "Version(rawValue: \(raw))"
        }
    }
}
