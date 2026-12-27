public import ISO_8824_1

extension IETF.RFC.`5280`.SubjectKeyIdentifier {
    @frozen public enum Method: Hashable {
        case sha1
        case truncatedSHA1
    }

    public init(
        identifying key: IETF.RFC.`5280`.SubjectPublicKeyInfo,
        by method: Method,
        hashing sha1: ([UInt8]) -> [UInt8]
    ) throws(ISO.`8824`.`1`.Error) {
        let hash = sha1(Array(key.subjectPublicKey.bytes))
        guard hash.count == 20 else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "A SHA-1 hash has 20 octets; got \(hash.count)")
        }
        let identifier =
            switch method {
            case .sha1: hash
            case .truncatedSHA1: hash.suffix(8).enumerated().map { $0.offset == 0 ? 0x40 | ($0.element & 0x0F) : $0.element }
            }
        self.init(keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: ArraySlice(identifier)))
    }
}
