public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280`.Certificate {
    @frozen public struct SerialNumber: Hashable {
        public var bytes: ArraySlice<UInt8>

        public init(bytes: ArraySlice<UInt8>) {
            self.bytes = bytes
        }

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
            self.bytes = ArraySlice(content)
        }
    }
}

extension IETF.RFC.`5280`.Certificate.SerialNumber {
    public var isRFC5280Conformant: Bool {
        guard let first = self.bytes.first else { return false }
        guard first & 0x80 == 0 else { return false }
        guard self.bytes.contains(where: { $0 != 0 }) else { return false }
        return self.bytes.count <= 20
    }
}

extension IETF.RFC.`5280`.Certificate.SerialNumber: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .integer
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        guard node.identifier == identifier else {
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
        guard case .primitive(let content) = node.content else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "CertificateSerialNumber INTEGER must be primitively encoded")
        }
        guard let first = content.first else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "An INTEGER has at least one content octet")
        }
        if let second = content.dropFirst().first, (first == 0x00 && second & 0x80 == 0) || (first == 0xFF && second & 0x80 != 0) {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "INTEGER has a needless leading octet")
        }
        self.bytes = content
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        coder.appendPrimitiveNode(identifier: identifier) { (bytes: inout [UInt8]) in
            bytes.append(contentsOf: self.bytes)
        }
    }
}

extension IETF.RFC.`5280`.Certificate.SerialNumber: CustomStringConvertible {
    public var description: String {
        self.bytes.map { byte in
            let hex = String(byte, radix: 16)
            return hex.count == 1 ? "0\(hex)" : hex
        }.joined(separator: ":")
    }
}
