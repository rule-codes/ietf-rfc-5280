import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.DeltaCRLIndicator Tests` {
    @Test(.tags(.`section 5.2.4`))
    func `The extension is critical and holds the base CRL number as an integer`() throws {
        let indicator = IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: IETF.RFC.`5280`.CRLNumber(UInt64(0x80)))
        let certificateExtension = try indicator.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 27])
        #expect(Array(certificateExtension.extnValue.bytes) == [0x02, 0x02, 0x00, 0x80])
        #expect(try IETF.RFC.`5280`.DeltaCRLIndicator(certificateExtension) == indicator)
    }

    @Test
    func `An extension with another identifier is refused`() throws {
        let other = try IETF.RFC.`5280`.CRLNumber(UInt64(1)).makeExtension()
        #expect(throws: ISO.`8824`.`1`.Error.self) { try IETF.RFC.`5280`.DeltaCRLIndicator(other) }
    }
}
