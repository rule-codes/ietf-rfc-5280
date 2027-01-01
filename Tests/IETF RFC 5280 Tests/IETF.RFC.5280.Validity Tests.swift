import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Validity Tests` {}

extension `IETF.RFC.5280.Validity Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.Validity Tests`.Test.Unit {

    @Test(.tags(.`section 4.1.2.5`))
    func `Round-trips a UTCTime interval`() throws {
        let validity = IETF.RFC.`5280`.Validity(
            notBefore: try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 7, day: 23, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)),
            notAfter: try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2027, month: 7, day: 23, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0))
        )
        #expect(try roundTrips(validity))
        #expect(!validity.hasNoWellDefinedExpiration)
    }
}

extension `IETF.RFC.5280.Validity Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.1.2.5`))
    func `Recognizes the 9999-12-31 sentinel`() throws {
        let validity = IETF.RFC.`5280`.Validity(
            notBefore: try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)),
            notAfter: try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 9999, month: 12, day: 31, hours: 23, minutes: 59, seconds: 59, fractionalSeconds: 0))
        )
        #expect(validity.hasNoWellDefinedExpiration)
        #expect(try roundTrips(validity))
    }

    @Test
    func `A nearby GeneralizedTime is not the sentinel`() throws {
        let validity = IETF.RFC.`5280`.Validity(
            notBefore: try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2026, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)),
            notAfter: try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 9999, month: 12, day: 31, hours: 23, minutes: 59, seconds: 58, fractionalSeconds: 0))
        )
        #expect(!validity.hasNoWellDefinedExpiration)
    }
}
