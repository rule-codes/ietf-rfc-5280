public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct CRLNumber: Hashable, Sendable {
        public var bytes: ArraySlice<UInt8>

        public init(bytes: ArraySlice<UInt8>) {
            self.bytes = bytes
        }
    }
}

extension IETF.RFC.`5280`.CRLNumber {
    public init(_ value: some FixedWidthInteger & UnsignedInteger) {
        var content: [UInt8] = []
        var remaining = value
        while remaining > 0 {
            content.append(UInt8(truncatingIfNeeded: remaining))
            remaining >>= 8
        }
        if content.isEmpty {
            content = [0]
        }
        content.reverse()
        if let first = content.first, first & 0x80 == 0x80 {
            content.insert(0, at: 0)
        }
        self.bytes = content[...]
    }

    public var isRFC5280Conformant: Bool {
        guard let first = self.bytes.first else { return false }
        guard first & 0x80 == 0 else { return false }
        return self.bytes.count <= 20
    }
}

extension IETF.RFC.`5280`.CRLNumber: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .integer
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self.init(bytes: try ArraySlice<UInt8>(derEncoded: node, withIdentifier: identifier))
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try self.bytes.serialize(into: &coder, withIdentifier: identifier)
    }
}

extension IETF.RFC.`5280`.CRLNumber {
    public static var extensionID: ISO.`8824`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.cRLNumber
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.Error.invalidASN1Object(reason: "Expected id-ce-cRLNumber, got \(certificateExtension.extnID)")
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
