import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.SubjectKeyIdentifier.Method Tests` {
    @Test(.tags(.`section 4.2.1.2`))
    func `Key identifiers by methods 1 and 2`() throws {
        let certificate = try IETF.RFC.`5280`.Certificate(derEncoded: AppendixC.selfSignedCertificate)
        let key = certificate.tbsCertificate.subjectPublicKeyInfo
        let digest: [UInt8] = [
            0x08, 0x68, 0xaf, 0x85, 0x33, 0xc8, 0x39, 0x4a, 0x7a, 0xf8,
            0x82, 0x93, 0x8e, 0x70, 0x6a, 0x4a, 0x20, 0x84, 0x2c, 0x32,
        ]
        let hashing = { (bytes: [UInt8]) in
            #expect(bytes == Array(key.subjectPublicKey.bytes))
            return digest
        }
        let first = try IETF.RFC.`5280`.SubjectKeyIdentifier(identifying: key, by: .sha1, hashing: hashing)
        #expect(Array(first.keyIdentifier.bytes) == digest)
        let second = try IETF.RFC.`5280`.SubjectKeyIdentifier(identifying: key, by: .truncatedSHA1, hashing: hashing)
        #expect(Array(second.keyIdentifier.bytes) == [0x4e, 0x70, 0x6a, 0x4a, 0x20, 0x84, 0x2c, 0x32])
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.SubjectKeyIdentifier(identifying: key, by: .sha1) { _ in [0x00] }
        }
    }
}
