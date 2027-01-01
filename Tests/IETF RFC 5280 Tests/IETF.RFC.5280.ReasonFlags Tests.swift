import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.ReasonFlags Tests` {
    @Test(.tags(.`section 4.2.1.13`))
    func `Each reason is its named bit of RFC 5280, 4.2.1.13`() {
        let bits: [(reason: WritableKeyPath<IETF.RFC.`5280`.ReasonFlags, Bool>, bit: Int)] = [
            (\.unused, 0), (\.keyCompromise, 1), (\.cACompromise, 2), (\.affiliationChanged, 3), (\.superseded, 4),
            (\.cessationOfOperation, 5), (\.certificateHold, 6), (\.privilegeWithdrawn, 7), (\.aACompromise, 8),
        ]
        for (reason, bit) in bits {
            var reasons = IETF.RFC.`5280`.ReasonFlags()
            #expect(!reasons[keyPath: reason], "bit \(bit)")
            reasons[keyPath: reason] = true
            #expect(reasons.rawValue == 0x8000 >> bit)
            #expect(reasons[keyPath: reason], "bit \(bit)")
            reasons[keyPath: reason] = false
            #expect(reasons.rawValue == 0)
        }
    }
}

extension `IETF.RFC.5280.ReasonFlags Tests` {
    @Test
    func `The ninth reason takes a second octet`() throws {
        var flags = IETF.RFC.`5280`.ReasonFlags()
        flags.aACompromise = true
        #expect(try derBytes(of: flags) == [0x03, 0x03, 0x07, 0x00, 0x80])
        #expect(try roundTrips(flags))
        #expect(try roundTrips(IETF.RFC.`5280`.ReasonFlags.all))
        #expect(try roundTrips(IETF.RFC.`5280`.ReasonFlags(rawValue: 0x0100)))
    }

    @Test
    func `Bits past the ninth are refused`() {
        for bytes: [UInt8] in [[0x03, 0x03, 0x06, 0x00, 0x40], [0x03, 0x04, 0x00, 0x80, 0x00, 0x01]] {
            #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) { _ = try IETF.RFC.`5280`.ReasonFlags(derEncoded: bytes) }
            #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) { _ = try IETF.RFC.`5280`.KeyUsage(derEncoded: bytes) }
        }
        #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) { _ = try derBytes(of: IETF.RFC.`5280`.ReasonFlags(rawValue: 0x0040)) }
    }

    @Test
    func `Only the eight reasons together cover all reasons`() {
        let reasons: [WritableKeyPath<IETF.RFC.`5280`.ReasonFlags, Bool>] = [
            \.keyCompromise, \.cACompromise, \.affiliationChanged, \.superseded,
            \.cessationOfOperation, \.certificateHold, \.privilegeWithdrawn, \.aACompromise,
        ]
        #expect(IETF.RFC.`5280`.ReasonFlags.all.coversAllReasons)
        for reason in reasons {
            var flags = IETF.RFC.`5280`.ReasonFlags.all
            flags[keyPath: reason] = false
            #expect(!flags.coversAllReasons)
        }
    }
}
