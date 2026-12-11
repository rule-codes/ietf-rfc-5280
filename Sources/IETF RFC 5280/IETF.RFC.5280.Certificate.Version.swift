public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280`.Certificate {
    @frozen public struct Version: Hashable, Sendable, RawRepresentable, Comparable {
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

extension IETF.RFC.`5280`.Certificate.Version: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .integer
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self.init(rawValue: try Int(derEncoded: node, withIdentifier: identifier))
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        // swift-linter:disable:next chained rawvalue access
        // REASON: the INTEGER serializer of this type is where its raw value meets the wire.
        try self.rawValue.serialize(into: &coder, withIdentifier: identifier)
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
