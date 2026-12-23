import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.DirectoryString Tests` {}

extension `IETF.RFC.5280.DirectoryString Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
    }
}

extension `IETF.RFC.5280.DirectoryString Tests`.Test.Unit {

    @Test
    func `Parses each CHOICE arm by identifier`() throws {
        let printable = try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x13, 0x01, 0x41])
        guard case .printableString = printable else {
            Issue.record("Expected the printableString arm")
            return
        }

        let utf8 = try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x0c, 0x01, 0x41])
        guard case .utf8String = utf8 else {
            Issue.record("Expected the utf8String arm")
            return
        }

        let teletex = try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x14, 0x01, 0x41])
        guard case .teletexString = teletex else {
            Issue.record("Expected the teletexString arm")
            return
        }

        let bmp = try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x1e, 0x02, 0x00, 0x41])
        guard case .bmpString = bmp else {
            Issue.record("Expected the bmpString arm")
            return
        }

        let universal = try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x1c, 0x04, 0x00, 0x00, 0x00, 0x41])
        guard case .universalString = universal else {
            Issue.record("Expected the universalString arm")
            return
        }
    }

    @Test
    func `Only the profile's preferred arms are flagged preferred`() throws {
        #expect(try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x13, 0x01, 0x41]).isRFC5280Preferred)
        #expect(try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x0c, 0x01, 0x41]).isRFC5280Preferred)
        #expect(try !IETF.RFC.`5280`.DirectoryString(derEncoded: [0x14, 0x01, 0x41]).isRFC5280Preferred)
        #expect(try !IETF.RFC.`5280`.DirectoryString(derEncoded: [0x1e, 0x02, 0x00, 0x41]).isRFC5280Preferred)
        #expect(try !IETF.RFC.`5280`.DirectoryString(derEncoded: [0x1c, 0x04, 0x00, 0x00, 0x00, 0x41]).isRFC5280Preferred)
    }

    @Test
    func `Rejects a non-DirectoryString field`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.DirectoryString(derEncoded: [0x16, 0x01, 0x41])
        }
    }

    @Test
    func `Round-trips`() throws {
        #expect(try roundTrips(IETF.RFC.`5280`.DirectoryString.utf8String(ISO.`8824`.`1`.UTF8String("Zürich"))))
        #expect(try roundTrips(IETF.RFC.`5280`.DirectoryString.printableString(ISO.`8824`.`1`.PrintableString("Zurich"))))
    }
}
