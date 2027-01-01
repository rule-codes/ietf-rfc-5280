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

    @Test
    func `The identifiers of noRevAvail and ocsp-nocheck`() {
        #expect(IETF.RFC.`5280`.Extension.ID.noRevAvail == [2, 5, 29, 56])
        #expect(IETF.RFC.`5280`.Extension.ID.ocspNoCheck == [1, 3, 6, 1, 5, 5, 7, 48, 1, 5])
    }
}
