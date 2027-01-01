import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.Extension.ID Tests` {
    @Test(.tags(.`section A.2`))
    func `The identifiers of cRLNumber and reasonCode`() {
        #expect(IETF.RFC.`5280`.Extension.ID.cRLNumber == [2, 5, 29, 20])
        #expect(IETF.RFC.`5280`.Extension.ID.reasonCode == [2, 5, 29, 21])
    }
}
