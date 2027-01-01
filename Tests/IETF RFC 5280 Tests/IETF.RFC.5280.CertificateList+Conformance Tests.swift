import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.CertificateList+Conformance Tests` {
    @Test(.tags(.`section 5.1.1.3`))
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

extension `IETF.RFC.5280.CertificateList+Conformance Tests` {
    @Test(.tags(.`section 5.1.1.2`, .`section 5.1.2.2`))
    func `A CRL holds the bytes of its values`() throws {
        let tbs = IETF.RFC.`5280`.TBSCertList(
            version: .v2,
            signature: Sample.algorithm,
            issuer: try Sample.name("Issuer"),
            thisUpdate: try Sample.time(2026),
            nextUpdate: try Sample.time(2027),
            crlExtensions: [try Sample.authorityKey(), try IETF.RFC.`5280`.CRLNumber(UInt64(1)).makeExtension()]
        )
        func signed(_ tbs: IETF.RFC.`5280`.TBSCertList, bytes: [UInt8]) throws -> IETF.RFC.`5280`.CertificateList {
            IETF.RFC.`5280`.CertificateList(
                tbsCertList: tbs,
                signatureAlgorithm: Sample.algorithm,
                signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00]),
                tbsCertListBytes: bytes
            )
        }
        let bytes = try derBytes(of: tbs)
        #expect(try signed(tbs, bytes: bytes).isRFC5280Conformant)
        #expect(try !signed(tbs, bytes: bytes.dropLast()).isRFC5280Conformant)
        var unwritable = tbs
        unwritable.issuer = IETF.RFC.`5280`.Name([IETF.RFC.`5280`.RelativeDistinguishedName([])])
        #expect(try !signed(unwritable, bytes: bytes).isRFC5280Conformant)
    }
}
