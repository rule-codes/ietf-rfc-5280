import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.SubjectKeyIdentifier Tests` {}

extension `IETF.RFC.5280.SubjectKeyIdentifier Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
    }
}

extension `IETF.RFC.5280.SubjectKeyIdentifier Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.1.2`))
    func `Serializes to a bare OCTET STRING`() throws {
        let ski = IETF.RFC.`5280`.SubjectKeyIdentifier(
            keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: [0xde, 0xad, 0xbe, 0xef])
        )
        let fixture: [UInt8] = [0x04, 0x04, 0xde, 0xad, 0xbe, 0xef]
        #expect(try derBytes(of: ski) == fixture)
        #expect(try IETF.RFC.`5280`.SubjectKeyIdentifier(derEncoded: fixture) == ski)
    }

    @Test(.tags(.`section 4.2.1.2`))
    func `The extension bridge defaults to non-critical`() throws {
        let ski = IETF.RFC.`5280`.SubjectKeyIdentifier(
            keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x02, 0x03])
        )
        let certificateExtension = try ski.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.subjectKeyIdentifier)
        #expect(Array(certificateExtension.extnValue.bytes) == [0x04, 0x03, 0x01, 0x02, 0x03])
        #expect(try IETF.RFC.`5280`.SubjectKeyIdentifier(certificateExtension) == ski)
    }
}
