import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.ReasonFlags Tests` {
    @Test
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
