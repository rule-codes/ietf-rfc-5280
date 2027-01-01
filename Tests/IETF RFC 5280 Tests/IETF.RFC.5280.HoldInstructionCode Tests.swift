import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.HoldInstructionCode Tests` {
    @Test(.tags(.`section A.2`))
    func `HoldInstructionCode holds one of its three instructions`() throws {
        typealias ID = IETF.RFC.`5280`.HoldInstructionCode.ID
        let code = IETF.RFC.`5280`.HoldInstructionCode(instruction: ID.reject)
        #expect(try derBytes(of: code) == [0x06, 0x07, 0x52, 0x86, 0x48, 0xce, 0x38, 0x02, 0x03])
        #expect(try IETF.RFC.`5280`.HoldInstructionCode(code.makeExtension()) == code)
        #expect(ID.none == [2, 2, 840, 10040, 2, 1])
        #expect(ID.callIssuer == [2, 2, 840, 10040, 2, 2])
    }
}
