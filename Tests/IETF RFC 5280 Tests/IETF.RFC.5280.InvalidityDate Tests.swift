import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.InvalidityDate Tests` {
    @Test(.tags(.`section 5.3.2`))
    func `The extension is not critical and gives the date back`() throws {
        let encoded: [UInt8] = [0x18, 0x0f] + Array("20260101000000Z".utf8)
        let invalidity = try IETF.RFC.`5280`.InvalidityDate(derEncoded: encoded)
        let certificateExtension = try invalidity.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 24])
        #expect(Array(certificateExtension.extnValue.bytes) == encoded)
        #expect(try IETF.RFC.`5280`.InvalidityDate(certificateExtension) == invalidity)
    }
}
