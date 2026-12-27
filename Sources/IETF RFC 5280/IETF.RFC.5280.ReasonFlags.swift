public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct ReasonFlags: Hashable {
        public var rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }

        public init() {
            self.rawValue = 0
        }
    }
}

extension IETF.RFC.`5280`.ReasonFlags {
    private subscript(bit bit: Int) -> Bool {
        get { self.rawValue & (0x8000 >> bit) != 0 }
        set {
            if newValue {
                self.rawValue |= (0x8000 >> bit)
            } else {
                self.rawValue &= ~(0x8000 >> bit)
            }
        }
    }

    var coversAllReasons: Bool {
        self.keyCompromise && self.cACompromise && self.affiliationChanged && self.superseded
            && self.cessationOfOperation && self.certificateHold && self.privilegeWithdrawn && self.aACompromise
    }

    public var unused: Bool {
        get { self[bit: 0] }
        set { self[bit: 0] = newValue }
    }

    public var keyCompromise: Bool {
        get { self[bit: 1] }
        set { self[bit: 1] = newValue }
    }

    public var cACompromise: Bool {
        get { self[bit: 2] }
        set { self[bit: 2] = newValue }
    }

    public var affiliationChanged: Bool {
        get { self[bit: 3] }
        set { self[bit: 3] = newValue }
    }

    public var superseded: Bool {
        get { self[bit: 4] }
        set { self[bit: 4] = newValue }
    }

    public var cessationOfOperation: Bool {
        get { self[bit: 5] }
        set { self[bit: 5] = newValue }
    }

    public var certificateHold: Bool {
        get { self[bit: 6] }
        set { self[bit: 6] = newValue }
    }

    public var privilegeWithdrawn: Bool {
        get { self[bit: 7] }
        set { self[bit: 7] = newValue }
    }

    public var aACompromise: Bool {
        get { self[bit: 8] }
        set { self[bit: 8] = newValue }
    }
}

extension IETF.RFC.`5280`.ReasonFlags: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        ISO.`8824`.`1`.BitString.defaultIdentifier
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        let bits = try ISO.`8824`.`1`.BitString(derEncoded: node, withIdentifier: identifier)
        guard bits.bytes.count <= 2 || unknown == .ignored else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "ReasonFlags defines named bits 0–8; got \(bits.bytes.count) content octets")
        }
        if let last = bits.bytes.last, last >> UInt8(clamping: bits.paddingBits.rawValue) & 1 == 0 {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "ReasonFlags is a named bit list, whose DER encoding omits trailing zero bits")
        }
        var rawValue: UInt16 = 0
        for (offset, byte) in bits.bytes.prefix(2).enumerated() {
            rawValue |= UInt16(byte) << (8 * (1 - offset))
        }
        guard rawValue & 0x007F == 0 || unknown == .ignored else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "ReasonFlags carries set bits beyond aACompromise(8)")
        }
        self.rawValue = rawValue & 0xFF80
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard self.rawValue & 0x007F == 0 else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "ReasonFlags carries set bits beyond aACompromise(8)")
        }
        let bits: ISO.`8824`.`1`.BitString
        if self.rawValue == 0 {
            bits = try ISO.`8824`.`1`.BitString(bytes: [], paddingBits: 0)
        } else {
            let raw = self.rawValue
            let highestSetBit = 15 - raw.trailingZeroBitCount
            bits =
                if highestSetBit <= 7 {
                    try ISO.`8824`.`1`.BitString(
                        bytes: [UInt8(self.rawValue >> 8)],
                        paddingBits: Cardinal(UInt(7 - highestSetBit))
                    )
                } else {
                    try ISO.`8824`.`1`.BitString(
                        bytes: [UInt8(self.rawValue >> 8), UInt8(truncatingIfNeeded: self.rawValue)],
                        paddingBits: Cardinal(UInt(15 - highestSetBit))
                    )
                }
        }
        try bits.serialize(into: &coder, withIdentifier: identifier)
    }
}
