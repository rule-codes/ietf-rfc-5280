import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.CertificateList+Conformance Tests` {
    @Test
    func `CertificateList keeps the bytes that were signed`() throws {
        let decoded = try IETF.RFC.`5280`.CertificateList(derEncoded: AppendixC.revocationList)
        #expect(decoded.isRFC5280Conformant)

        let unsigned = IETF.RFC.`5280`.TBSCertList(
            signature: decoded.tbsCertList.signature,
            issuer: decoded.tbsCertList.issuer,
            thisUpdate: decoded.tbsCertList.thisUpdate
        )
        var tbs = try derBytes(of: unsigned) + [0x30, 0x00]
        tbs[1] += 2
        let tail = try derBytes(of: decoded.signatureAlgorithm) + derBytes(of: decoded.signatureValue)
        let length = tbs.count + tail.count
        #expect((128...255).contains(length))
        let bytes = [0x30, 0x81, UInt8(length)] + tbs + tail
        let empty = try IETF.RFC.`5280`.CertificateList(derEncoded: bytes)
        #expect(empty.tbsCertListBytes == tbs)
        #expect(try derBytes(of: empty) == bytes)
        #expect(!empty.isRFC5280Conformant)
    }
}
