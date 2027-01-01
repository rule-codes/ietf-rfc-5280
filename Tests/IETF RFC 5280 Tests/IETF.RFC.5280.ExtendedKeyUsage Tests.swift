import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.ExtendedKeyUsage Tests` {}

extension `IETF.RFC.5280.ExtendedKeyUsage Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.ExtendedKeyUsage Tests`.Test.Unit {

    @Test
    func `Serializes serverAuth and clientAuth to the known DER bytes`() throws {
        let usage = IETF.RFC.`5280`.ExtendedKeyUsage([
            IETF.RFC.`5280`.ExtendedKeyUsage.ID.serverAuth,
            IETF.RFC.`5280`.ExtendedKeyUsage.ID.clientAuth,
        ])
        let fixture: [UInt8] = [
            0x30, 0x14,
            0x06, 0x08, 0x2b, 0x06, 0x01, 0x05, 0x05, 0x07, 0x03, 0x01,
            0x06, 0x08, 0x2b, 0x06, 0x01, 0x05, 0x05, 0x07, 0x03, 0x02,
        ]
        #expect(try derBytes(of: usage) == fixture)
        #expect(try IETF.RFC.`5280`.ExtendedKeyUsage(derEncoded: fixture) == usage)
    }

    @Test(.tags(.`section 4.2.1.12`, .`section A.2`))
    func `Key purposes carry the RFC 5280 assigned values`() {
        #expect(IETF.RFC.`5280`.ExtendedKeyUsage.ID.anyExtendedKeyUsage.description == "2.5.29.37.0")
        #expect(IETF.RFC.`5280`.ExtendedKeyUsage.ID.serverAuth.description == "1.3.6.1.5.5.7.3.1")
        #expect(IETF.RFC.`5280`.ExtendedKeyUsage.ID.clientAuth.description == "1.3.6.1.5.5.7.3.2")
        #expect(IETF.RFC.`5280`.ExtendedKeyUsage.ID.codeSigning.description == "1.3.6.1.5.5.7.3.3")
        #expect(IETF.RFC.`5280`.ExtendedKeyUsage.ID.emailProtection.description == "1.3.6.1.5.5.7.3.4")
        #expect(IETF.RFC.`5280`.ExtendedKeyUsage.ID.timeStamping.description == "1.3.6.1.5.5.7.3.8")
        #expect(IETF.RFC.`5280`.ExtendedKeyUsage.ID.ocspSigning.description == "1.3.6.1.5.5.7.3.9")
    }
}

extension `IETF.RFC.5280.ExtendedKeyUsage Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.2.1.12`))
    func `An empty sequence is rejected at the wire boundary`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.ExtendedKeyUsage(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.ExtendedKeyUsage([]))
        }
    }

    @Test
    func `The extension bridge defaults to non-critical`() throws {
        let usage = IETF.RFC.`5280`.ExtendedKeyUsage([IETF.RFC.`5280`.ExtendedKeyUsage.ID.serverAuth])
        let certificateExtension = try usage.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.extendedKeyUsage)
        #expect(try IETF.RFC.`5280`.ExtendedKeyUsage(certificateExtension) == usage)
    }
}
