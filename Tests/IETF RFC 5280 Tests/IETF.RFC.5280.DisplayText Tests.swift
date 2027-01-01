import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.DisplayText Tests` {}

extension `IETF.RFC.5280.DisplayText Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.DisplayText Tests`.Test.Unit {

    @Test
    func `Every arm round-trips`() throws {
        #expect(try roundTrips(IETF.RFC.`5280`.DisplayText.utf8String(ISO.`8824`.`1`.UTF8String("Notice"))))
        #expect(try roundTrips(IETF.RFC.`5280`.DisplayText.ia5String(ISO.`8824`.`1`.IA5String("Notice"))))
        #expect(try roundTrips(IETF.RFC.`5280`.DisplayText.visibleString(ISO.`8824`.`1`.VisibleString("Notice"))))
    }

    @Test
    func `UTF8String is the preferred arm`() throws {
        #expect(IETF.RFC.`5280`.DisplayText.utf8String(ISO.`8824`.`1`.UTF8String("Notice")).isRFC5280Preferred)
        #expect(!(IETF.RFC.`5280`.DisplayText.ia5String(ISO.`8824`.`1`.IA5String("Notice")).isRFC5280Preferred))
    }

    @Test(.tags(.`section 4.2.1.4`))
    func `A UserNotice with both fields round-trips`() throws {
        let notice = IETF.RFC.`5280`.UserNotice(
            noticeRef: IETF.RFC.`5280`.NoticeReference(
                organization: .utf8String(ISO.`8824`.`1`.UTF8String("Example Org")),
                noticeNumbers: [1, 2, 3]
            ),
            explicitText: .utf8String(ISO.`8824`.`1`.UTF8String("See the CPS"))
        )
        #expect(try roundTrips(notice))

        let reparsed = try IETF.RFC.`5280`.UserNotice(derEncoded: try derBytes(of: notice))
        #expect(reparsed.noticeRef?.noticeNumbers == [1, 2, 3])
        #expect(reparsed.explicitText == .utf8String(ISO.`8824`.`1`.UTF8String("See the CPS")))
    }

    @Test
    func `A UserNotice with only explicit text round-trips`() throws {
        let notice = IETF.RFC.`5280`.UserNotice(explicitText: .utf8String(ISO.`8824`.`1`.UTF8String("Text only")))
        #expect(try roundTrips(notice))
        let reparsed = try IETF.RFC.`5280`.UserNotice(derEncoded: try derBytes(of: notice))
        #expect(reparsed.noticeRef == nil)
        #expect(reparsed.explicitText != nil)
    }

    @Test
    func `A UserNotice with only a notice reference round-trips`() throws {
        let notice = IETF.RFC.`5280`.UserNotice(
            noticeRef: IETF.RFC.`5280`.NoticeReference(
                organization: .utf8String(ISO.`8824`.`1`.UTF8String("Example Org")),
                noticeNumbers: [7]
            )
        )
        #expect(try roundTrips(notice))
        let reparsed = try IETF.RFC.`5280`.UserNotice(derEncoded: try derBytes(of: notice))
        #expect(reparsed.noticeRef != nil)
        #expect(reparsed.explicitText == nil)
    }
}

extension `IETF.RFC.5280.DisplayText Tests`.Test.`Edge Case` {

    @Test
    func `The 200-character bound is reported, not enforced on parse`() throws {
        let long = IETF.RFC.`5280`.DisplayText.utf8String(ISO.`8824`.`1`.UTF8String(String(repeating: "a", count: 201)))
        #expect(!long.isRFC5280Conformant)
        #expect(try roundTrips(long))

        let bounded = IETF.RFC.`5280`.DisplayText.utf8String(ISO.`8824`.`1`.UTF8String(String(repeating: "a", count: 200)))
        #expect(bounded.isRFC5280Conformant)
    }

    @Test
    func `An empty display text is non-conformant`() {
        #expect(!IETF.RFC.`5280`.DisplayText.utf8String(ISO.`8824`.`1`.UTF8String("")).isRFC5280Conformant)
    }

    @Test
    func `A non-string node is rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.DisplayText(derEncoded: [0x02, 0x01, 0x01])
        }
    }

    @Test
    func `The noticeRef option is reported non-conformant`() {
        let withRef = IETF.RFC.`5280`.UserNotice(
            noticeRef: IETF.RFC.`5280`.NoticeReference(
                organization: .utf8String(ISO.`8824`.`1`.UTF8String("Org")),
                noticeNumbers: [1]
            )
        )
        #expect(!withRef.isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.UserNotice(explicitText: .utf8String(ISO.`8824`.`1`.UTF8String("Fine"))).isRFC5280Conformant)
    }
}

extension `IETF.RFC.5280.DisplayText Tests`.Test.`Edge Case` {
    @Test(.tags(.`section 4.2.1.4`))
    func `DisplayText counts characters and refuses IA5String and controls`() throws {
        let utf8 = { (text: String) in IETF.RFC.`5280`.DisplayText.utf8String(ISO.`8824`.`1`.UTF8String(text)) }
        #expect(utf8(String(repeating: "é", count: 150)).isRFC5280Conformant)
        #expect(!utf8("line\u{0085}break").isRFC5280Conformant)
        #expect(!utf8("tab\t").isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.DisplayText.ia5String(ISO.`8824`.`1`.IA5String("Notice")).isRFC5280Conformant)
    }
}

extension `IETF.RFC.5280.DisplayText Tests`.Test.Unit {
    @Test
    func `A visible and a two-octet string conform by their characters`() throws {
        let visible = IETF.RFC.`5280`.DisplayText.visibleString(ISO.`8824`.`1`.VisibleString("notice"))
        #expect(visible.isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.DisplayText.visibleString("").isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.DisplayText.visibleString(try ISO.`8824`.`1`.VisibleString(String(repeating: "a", count: 201))).isRFC5280Conformant)
        let bmp = IETF.RFC.`5280`.DisplayText.bmpString(ISO.`8824`.`1`.BMPString(contentBytes: [0x00, 0x41]))
        #expect(bmp.isRFC5280Conformant)
        #expect(try derBytes(of: bmp) == [0x1E, 0x02, 0x00, 0x41])
        #expect(try IETF.RFC.`5280`.DisplayText(derEncoded: [0x1E, 0x02, 0x00, 0x41]) == bmp)
        #expect(!IETF.RFC.`5280`.DisplayText.bmpString(ISO.`8824`.`1`.BMPString(contentBytes: [0x00, 0x41, 0x00])).isRFC5280Conformant)
        #expect(!IETF.RFC.`5280`.DisplayText.bmpString(ISO.`8824`.`1`.BMPString(contentBytes: [0x00, 0x07])).isRFC5280Conformant)
    }
}
