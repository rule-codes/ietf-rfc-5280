import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.SubjectInformationAccess Tests` {
    @Test(.tags(.`section 4.2.2.2`))
    func `SubjectInformationAccess and its access methods`() throws {
        typealias ID = IETF.RFC.`5280`.AccessDescription.ID
        #expect(ID.timeStamping == [1, 3, 6, 1, 5, 5, 7, 48, 3])
        #expect(ID.caRepository == [1, 3, 6, 1, 5, 5, 7, 48, 5])
        let access = IETF.RFC.`5280`.SubjectInformationAccess([
            IETF.RFC.`5280`.AccessDescription(accessMethod: ID.caRepository, accessLocation: try Sample.uri("http://example.com/ca"))
        ])
        let made = try access.makeExtension()
        #expect(made.extnID == [1, 3, 6, 1, 5, 5, 7, 1, 11])
        #expect(!made.critical)
        #expect(try IETF.RFC.`5280`.SubjectInformationAccess(made) == access)
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.SubjectInformationAccess(derEncoded: [0x30, 0x00])
        }
    }
}
