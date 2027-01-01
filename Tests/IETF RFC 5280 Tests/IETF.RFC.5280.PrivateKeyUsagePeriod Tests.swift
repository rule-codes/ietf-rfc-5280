import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.PrivateKeyUsagePeriod Tests` {
    @Test(.tags(.`section A.2`))
    func `PrivateKeyUsagePeriod needs one of its times`() throws {
        let period = IETF.RFC.`5280`.PrivateKeyUsagePeriod(
            notAfter: try ISO.`8824`.`1`.GeneralizedTime(year: 2027, month: 1, day: 1, hours: 0, minutes: 0, seconds: 0, fractionalSeconds: 0)
        )
        let bytes = try derBytes(of: period)
        #expect(bytes.starts(with: [0x30, 0x11, 0x81, 0x0f]))
        #expect(try roundTrips(period))
        #expect(try IETF.RFC.`5280`.PrivateKeyUsagePeriod(period.makeExtension()) == period)
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.PrivateKeyUsagePeriod(derEncoded: [0x30, 0x00])
        }
    }
}
