public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct CRLReason: Hashable, Sendable, RawRepresentable {
        public var rawValue: Int

        public init(rawValue: Int) {
            self.rawValue = rawValue
        }
    }
}

extension IETF.RFC.`5280`.CRLReason {
    public static let unspecified = Self(rawValue: 0)

    public static let keyCompromise = Self(rawValue: 1)

    public static let cACompromise = Self(rawValue: 2)

    public static let affiliationChanged = Self(rawValue: 3)

    public static let superseded = Self(rawValue: 4)

    public static let cessationOfOperation = Self(rawValue: 5)

    public static let certificateHold = Self(rawValue: 6)

    public static let removeFromCRL = Self(rawValue: 8)

    public static let privilegeWithdrawn = Self(rawValue: 9)

    public static let aACompromise = Self(rawValue: 10)

    public var isRFC5280Assigned: Bool {
        (0...6).contains(self.rawValue) || (8...10).contains(self.rawValue)
    }

    public var isRFC5280Conformant: Bool {
        self.isRFC5280Assigned && self != .unspecified
    }
}

extension IETF.RFC.`5280`.CRLReason: CustomStringConvertible {
    public var description: String {
        switch self {
        case .unspecified: "unspecified"
        case .keyCompromise: "keyCompromise"
        case .cACompromise: "cACompromise"
        case .affiliationChanged: "affiliationChanged"
        case .superseded: "superseded"
        case .cessationOfOperation: "cessationOfOperation"
        case .certificateHold: "certificateHold"
        case .removeFromCRL: "removeFromCRL"
        case .privilegeWithdrawn: "privilegeWithdrawn"
        case .aACompromise: "aACompromise"
        default: "CRLReason(rawValue: \(self.rawValue))"
        }
    }
}

extension IETF.RFC.`5280`.CRLReason: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .enumerated
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self.init(rawValue: try Int(derEncoded: node, withIdentifier: identifier))
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        // swift-linter:disable:next chained rawvalue access
        // REASON: the ENUMERATED serializer of this type is where its raw value meets the wire.
        try self.rawValue.serialize(into: &coder, withIdentifier: identifier)
    }
}

extension IETF.RFC.`5280`.CRLReason {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.reasonCode
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-cRLReasons, got \(certificateExtension.extnID)")
        }
        self = try Self(derEncoded: certificateExtension.extnValue.bytes)
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical) throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.Extension {
        var serializer = ISO.`8825`.DER.Serializer()
        try serializer.serialize(self)
        return IETF.RFC.`5280`.Extension(
            extnID: Self.extensionID,
            critical: criticality == .critical,
            extnValue: ISO.`8824`.OctetString(contentBytes: serializer.serializedBytes[...])
        )
    }
}
