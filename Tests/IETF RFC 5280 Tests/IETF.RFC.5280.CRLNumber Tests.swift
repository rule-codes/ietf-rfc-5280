import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.CRLNumber Tests` {
    @Test(.tags(.`section 5.2.3`))
    func `A number is conformant up to 20 octets and never negative`() {
        #expect(IETF.RFC.`5280`.CRLNumber(UInt64(0)).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.CRLNumber(bytes: ArraySlice([UInt8](repeating: 0x7f, count: 20))).isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.CRLNumber(bytes: ArraySlice([UInt8](repeating: 0x7f, count: 21))).isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.CRLNumber(bytes: [0xff]).isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.CRLNumber(bytes: []).isRFC5280Conformant)
    }

    @Test
    func `A number with its high bit set is read as the positive number it is`() throws {
        let encoded: [UInt8] = [0x02, 0x02, 0x00, 0x80]
        let number = try IETF.RFC.`5280`.CRLNumber(derEncoded: encoded)
        #expect(number == IETF.RFC.`5280`.CRLNumber(UInt64(0x80)))
        #expect(number.isRFC5280Conformant)
        #expect(try derBytes(of: number) == encoded)
    }

    @Test(.tags(.`section 5.2.3`))
    func `A negative number is refused`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) { try IETF.RFC.`5280`.CRLNumber(derEncoded: [0x02, 0x01, 0xff]) }
    }

    @Test
    func `An integer with a needless leading octet is refused`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) { try IETF.RFC.`5280`.CRLNumber(derEncoded: [0x02, 0x02, 0x00, 0x01]) }
    }
}
