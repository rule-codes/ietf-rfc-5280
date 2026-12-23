internal import Calendar_Gregorian
public import ISO_8824_1
public import Time

extension IETF.RFC.`5280`.Time {
    public init(_ instant: Time.Instant) throws(ISO.`8824`.`1`.Error) {
        let moment: Calendar.Gregorian.Moment
        do throws(Calendar.Gregorian.Conversion.Error) {
            moment = try instant.gregorian()
        } catch {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "instant is outside the range of an RFC 5280 time")
        }
        try self.init(
            ISO.`8824`.`1`.GeneralizedTime(
                year: Int(moment.year),
                month: Int(moment.month),
                day: Int(moment.day),
                hours: Int(moment.hour.value),
                minutes: Int(moment.minute.value),
                seconds: Int(moment.second.value),
                fractionalSeconds: 0
            )
        )
    }

    public var instant: Time.Instant {
        get throws(Time.Instant.Error) {
            let moment: Calendar.Gregorian.Moment
            do throws(Calendar.Gregorian.Moment.Error) {
                moment = try Calendar.Gregorian.Moment(
                    year: year,
                    month: month,
                    day: day,
                    hour: hours,
                    minute: minutes,
                    second: seconds
                )
            } catch {
                throw .overflow
            }
            do throws(Calendar.Gregorian.Conversion.Error) {
                return try Time.Instant(moment)
            } catch {
                throw .overflow
            }
        }
    }
}
