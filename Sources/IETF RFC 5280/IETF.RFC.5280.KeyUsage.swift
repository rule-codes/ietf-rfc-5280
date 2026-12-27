public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct KeyUsage: Hashable {
        public var rawValue: UInt16

        public init(rawValue: UInt16) {
            self.rawValue = rawValue
        }

        public init() {
            self.rawValue = 0
        }
    }
}

extension IETF.RFC.`5280`.KeyUsage {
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

    public var digitalSignature: Bool {
        get { self[bit: 0] }
        set { self[bit: 0] = newValue }
    }

    public var nonRepudiation: Bool {
        get { self[bit: 1] }
        set { self[bit: 1] = newValue }
    }

    public var keyEncipherment: Bool {
        get { self[bit: 2] }
        set { self[bit: 2] = newValue }
    }

    public var dataEncipherment: Bool {
        get { self[bit: 3] }
        set { self[bit: 3] = newValue }
    }

    public var keyAgreement: Bool {
        get { self[bit: 4] }
        set { self[bit: 4] = newValue }
    }

    public var keyCertSign: Bool {
        get { self[bit: 5] }
        set { self[bit: 5] = newValue }
    }

    public var cRLSign: Bool {
        get { self[bit: 6] }
        set { self[bit: 6] = newValue }
    }

    public var encipherOnly: Bool {
        get { self[bit: 7] }
        set { self[bit: 7] = newValue }
    }

    public var decipherOnly: Bool {
        get { self[bit: 8] }
        set { self[bit: 8] = newValue }
    }
}

extension IETF.RFC.`5280`.KeyUsage: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        ISO.`8824`.`1`.BitString.defaultIdentifier
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try self.init(derEncoded: node, withIdentifier: identifier, unknown: .refused)
    }

    init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier, unknown: IETF.RFC.`5280`.UnknownElements) throws(ISO.`8824`.`1`.Error) {
        let bits = try ISO.`8824`.`1`.BitString(derEncoded: node, withIdentifier: identifier)
        guard bits.bytes.count <= 2 || unknown == .ignored else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "KeyUsage defines named bits 0–8; got \(bits.bytes.count) content octets")
        }
        if let last = bits.bytes.last, last >> UInt8(clamping: bits.paddingBits.rawValue) & 1 == 0 {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "KeyUsage is a named bit list, whose DER encoding omits trailing zero bits")
        }
        var rawValue: UInt16 = 0
        for (offset, byte) in bits.bytes.prefix(2).enumerated() {
            rawValue |= UInt16(byte) << (8 * (1 - offset))
        }
        guard rawValue & 0x007F == 0 || unknown == .ignored else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "KeyUsage carries set bits beyond decipherOnly(8)")
        }
        self.rawValue = rawValue & 0xFF80
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard self.rawValue & 0x007F == 0 else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "KeyUsage carries set bits beyond decipherOnly(8)")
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

extension IETF.RFC.`5280`.KeyUsage {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.keyUsage
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-keyUsage, got \(certificateExtension.extnID)")
        }
        self = try Self(
            derEncoded: try ISO.`8825`.`1`.DER.parse(certificateExtension.extnValue.bytes),
            withIdentifier: Self.defaultIdentifier,
            unknown: IETF.RFC.`5280`.UnknownElements(certificateExtension)
        )
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .critical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
