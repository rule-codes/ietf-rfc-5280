import ISO_8824_1
import ISO_8825_1
import Testing
import Time

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Time Tests` {}

extension `IETF.RFC.5280.Time Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.Time Tests`.Test.Unit {

    @Test(.tags(.`section 4.1.2.5.1`))
    func `Parses UTCTime and reserializes identically`() throws {
        let fixture: [UInt8] = [
            0x17, 0x0d,
            0x32, 0x36, 0x30, 0x37, 0x32, 0x33, 0x31, 0x32, 0x30, 0x30, 0x30, 0x30, 0x5a,
        ]
        let time = try IETF.RFC.`5280`.Time(derEncoded: fixture)
        guard case .utcTime = time else {
            Issue.record("Expected the utcTime arm")
            return
        }
        #expect(time.year == 2026)
        #expect(time.month == 7)
        #expect(time.day == 23)
        #expect(time.hours == 12)
        #expect(try derBytes(of: time) == fixture)
    }

    @Test(.tags(.`section 4.1.2.5.2`))
    func `Parses GeneralizedTime and reserializes identically`() throws {
        let fixture: [UInt8] = [
            0x18, 0x0f,
            0x32, 0x30, 0x35, 0x30, 0x30, 0x31, 0x30, 0x31, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x5a,
        ]
        let time = try IETF.RFC.`5280`.Time(derEncoded: fixture)
        guard case .generalTime = time else {
            Issue.record("Expected the generalTime arm")
            return
        }
        #expect(time.year == 2050)
        #expect(try derBytes(of: time) == fixture)
    }

    @Test(.tags(.`section 4.1.2.5`, .`section 5.1.2.4`))
    func `Cutover chooses UTCTime through 2049`() throws {
        let time = try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2049, month: 12, day: 31, hours: 23, minutes: 59, seconds: 59, fractionalSeconds: 0))
        guard case .utcTime = time else {
            Issue.record("2049 must encode as UTCTime")
            return
        }
        #expect(time.isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.1.2.5`, .`section 5.1.2.4`))
    func `Cutover chooses GeneralizedTime from 2050`() throws {
        let time = try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2050, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0))
        guard case .generalTime = time else {
            Issue.record("2050 must encode as GeneralizedTime")
            return
        }
        #expect(time.isRFC5280Conformant)
    }

    @Test
    func `Comparable orders across the arms`() throws {
        let before = try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2049, month: 12, day: 31, hours: 23, minutes: 59, seconds: 59, fractionalSeconds: 0))
        let after = try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 2050, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0))
        #expect(before < after)
        #expect(!(after < before))
    }

    @Test
    func `Each component orders times, the larger ones first`() throws {
        func time(_ year: Int, _ month: Int, _ day: Int, _ hours: Int, _ minutes: Int, _ seconds: Int, _ fraction: Double = 0) throws -> IETF.RFC.`5280`.Time {
            .generalTime(
                try ISO.`8824`.`1`.GeneralizedTime(
                    year: year,
                    month: month,
                    day: day,
                    hours: hours,
                    minutes: minutes,
                    seconds: seconds,
                    fractionalSeconds: fraction
                )
            )
        }
        let ascending = [
            try time(2027, 1, 1, 0, 0, 0), try time(2027, 1, 1, 0, 0, 0, 0.5), try time(2027, 1, 1, 0, 0, 9),
            try time(2027, 1, 1, 0, 8, 0), try time(2027, 1, 1, 7, 0, 0), try time(2027, 1, 6, 0, 0, 0),
            try time(2027, 5, 1, 0, 0, 0), try time(2028, 1, 1, 0, 0, 0),
        ]
        for (index, earlier) in ascending.enumerated() {
            #expect(!(earlier < earlier))
            for later in ascending.dropFirst(index + 1) {
                #expect(earlier < later)
                #expect(!(later < earlier))
            }
        }
    }
}

extension `IETF.RFC.5280.Time Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.1.2.5.1`))
    func `UTCTime two-digit pivot`() throws {
        let fiftyFixture: [UInt8] = [
            0x17, 0x0d,
            0x35, 0x30, 0x30, 0x31, 0x30, 0x31, 0x30, 0x30, 0x30, 0x30, 0x30, 0x30, 0x5a,
        ]
        #expect(try IETF.RFC.`5280`.Time(derEncoded: fiftyFixture).year == 1950)

        let fortyNineFixture: [UInt8] = [
            0x17, 0x0d,
            0x34, 0x39, 0x31, 0x32, 0x33, 0x31, 0x32, 0x33, 0x35, 0x39, 0x35, 0x39, 0x5a,
        ]
        #expect(try IETF.RFC.`5280`.Time(derEncoded: fortyNineFixture).year == 2049)
    }

    @Test(.tags(.`section 4.1.2.5.1`))
    func `Pre-1950 dates require GeneralizedTime`() throws {
        let time = try IETF.RFC.`5280`.Time(ISO.`8824`.`1`.GeneralizedTime(year: 1949, month: 6, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0))
        guard case .generalTime = time else {
            Issue.record("1949 cannot be represented as UTCTime")
            return
        }
        #expect(time.isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.1.2.5`))
    func `GeneralizedTime inside the UTCTime range is nonconformant`() throws {
        let time = IETF.RFC.`5280`.Time.generalTime(
            try ISO.`8824`.`1`.GeneralizedTime(year: 2000, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        )
        #expect(!time.isRFC5280Conformant)
    }

    @Test
    func `Rejects a non-time field`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.Time(derEncoded: [0x02, 0x01, 0x00])
        }
    }
}

extension `IETF.RFC.5280.Time Tests`.Test.Unit {

    @Test
    func `Converts from and to a Time Instant`() throws {
        let instant = Time.Instant(secondsSinceUnixEpoch: 1_784_808_000)
        let time = try IETF.RFC.`5280`.Time(instant)
        guard case .utcTime = time else {
            Issue.record("Expected the utcTime arm")
            return
        }
        #expect(time.year == 2026)
        #expect(time.month == 7)
        #expect(time.day == 23)
        #expect(time.hours == 12)
        #expect(try time.instant == instant)
    }

    @Test
    func `Converts a year after 2049 to GeneralizedTime`() throws {
        let instant = Time.Instant(secondsSinceUnixEpoch: 2_556_144_000)
        let time = try IETF.RFC.`5280`.Time(instant)
        guard case .generalTime = time else {
            Issue.record("Expected the generalTime arm")
            return
        }
        #expect(time.year == 2051)
        #expect(try time.instant == instant)
    }

    @Test
    func `Drops the fraction of a second`() throws {
        let instant = try Time.Instant(secondsSinceUnixEpoch: 1_784_808_000, nanosecondFraction: 500_000_000)
        let time = try IETF.RFC.`5280`.Time(instant)
        #expect(time.fractionalSeconds == 0)
        #expect(try time.instant == Time.Instant(secondsSinceUnixEpoch: 1_784_808_000))
    }

    @Test
    func `Compares a validity period with an instant`() throws {
        let validity = IETF.RFC.`5280`.Validity(
            notBefore: try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: 1_767_225_600)),
            notAfter: try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: 1_798_761_600))
        )
        let inside = Time.Instant(secondsSinceUnixEpoch: 1_784_808_000)
        let before = Time.Instant(secondsSinceUnixEpoch: 1_767_225_599)
        let after = Time.Instant(secondsSinceUnixEpoch: 1_798_761_601)
        let notBefore = try validity.notBefore.instant
        let notAfter = try validity.notAfter.instant
        #expect(notBefore <= inside && inside <= notAfter)
        #expect(before < notBefore)
        #expect(notAfter < after)
    }
}

extension `IETF.RFC.5280.Time Tests`.Test.`Edge Case` {
    @Test
    func `An instant past the years 0 to 9999 is refused, and a leap second has no instant`() throws {
        for seconds in [Int64.min, -62_167_219_201, 253_402_300_800, Int64.max] {
            #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) {
                _ = try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: seconds))
            }
        }
        #expect(try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: 253_402_300_799)).year == 9999)
        let leap = IETF.RFC.`5280`.Time.generalTime(
            try ISO.`8824`.`1`.GeneralizedTime(year: 2016, month: 12, day: 31, hours: 23, minutes: 59, seconds: 60, fractionalSeconds: 0)
        )
        #expect(throws: Time.Instant.Error.overflow) { _ = try leap.instant }
    }

    @Test(.tags(.`section 4.1.2.5.2`))
    func `A fraction of a second is refused and does not conform`() throws {
        let half = try ISO.`8824`.`1`.GeneralizedTime(year: 2051, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0.5)
        #expect(throws: ISO.`8824`.`1`.Error.invalidASN1Object(reason: "")) { _ = try IETF.RFC.`5280`.Time(half) }
        #expect(!IETF.RFC.`5280`.Time.generalTime(half).isRFC5280Conformant)
    }
}
