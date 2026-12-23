public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct CRLNumber: Hashable {
        public var bytes: ArraySlice<UInt8>

        public init(bytes: ArraySlice<UInt8>) {
            self.bytes = bytes
        }
    }
}

extension IETF.RFC.`5280`.CRLNumber {
    public init(_ value: some FixedWidthInteger & UnsignedInteger) {
        self.init(bytes: IETF.RFC.`5280`.Certificate.SerialNumber(value).bytes)
    }

    public var isRFC5280Conformant: Bool {
        guard let first = self.bytes.first else { return false }
        guard first & 0x80 == 0 else { return false }
        return self.bytes.count <= 20
    }
}

extension IETF.RFC.`5280`.CRLNumber: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .integer
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        _ = try ArraySlice<UInt8>(derEncoded: node, withIdentifier: identifier)
        self.init(bytes: try IETF.RFC.`5280`.Certificate.SerialNumber(derEncoded: node, withIdentifier: identifier).bytes)
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try IETF.RFC.`5280`.Certificate.SerialNumber(bytes: self.bytes).serialize(into: &coder, withIdentifier: identifier)
    }
}

extension IETF.RFC.`5280`.CRLNumber {
    public static var extensionID: ISO.`8824`.`1`.ObjectIdentifier {
        IETF.RFC.`5280`.Extension.ID.cRLNumber
    }

    public init(_ certificateExtension: IETF.RFC.`5280`.Extension) throws(ISO.`8824`.`1`.Error) {
        guard certificateExtension.extnID == Self.extensionID else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Expected id-ce-cRLNumber, got \(certificateExtension.extnID)")
        }
        self = try Self(derEncoded: certificateExtension.extnValue.bytes)
    }

    public func makeExtension(criticality: IETF.RFC.`5280`.Extension.Criticality = .noncritical) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Extension {
        try IETF.RFC.`5280`.Extension(Self.extensionID, criticality: criticality, encoding: self)
    }
}
