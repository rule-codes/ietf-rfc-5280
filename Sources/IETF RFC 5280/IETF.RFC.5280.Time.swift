public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public enum Time: Hashable {
        case utcTime(ISO.`8824`.`1`.UTCTime)
        case generalTime(ISO.`8824`.`1`.GeneralizedTime)
    }
}

extension IETF.RFC.`5280`.Time {
    public init(_ time: ISO.`8824`.`1`.GeneralizedTime) throws(ISO.`8824`.`1`.Error) {
        guard time.fractionalSeconds == 0 else {
            throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "RFC 5280 times MUST NOT include fractional seconds")
        }
        self =
            if (1950...2049).contains(time.year) {
                .utcTime(
                    try ISO.`8824`.`1`.UTCTime(
                        year: time.year,
                        month: time.month,
                        day: time.day,
                        hours: time.hours,
                        minutes: time.minutes,
                        seconds: time.seconds
                    )
                )
            } else {
                .generalTime(time)
            }
    }

    public var year: Int {
        switch self {
        case .utcTime(let time): time.year
        case .generalTime(let time): time.year
        }
    }

    public var month: Int {
        switch self {
        case .utcTime(let time): time.month
        case .generalTime(let time): time.month
        }
    }

    public var day: Int {
        switch self {
        case .utcTime(let time): time.day
        case .generalTime(let time): time.day
        }
    }

    public var hours: Int {
        switch self {
        case .utcTime(let time): time.hours
        case .generalTime(let time): time.hours
        }
    }

    public var minutes: Int {
        switch self {
        case .utcTime(let time): time.minutes
        case .generalTime(let time): time.minutes
        }
    }

    public var seconds: Int {
        switch self {
        case .utcTime(let time): time.seconds
        case .generalTime(let time): time.seconds
        }
    }

    public var fractionalSeconds: Double {
        switch self {
        case .utcTime: 0
        case .generalTime(let time): time.fractionalSeconds
        }
    }

    public var isRFC5280Conformant: Bool {
        switch self {
        case .utcTime:
            return true

        case .generalTime(let time):
            guard time.rawFractionalSeconds.isEmpty else { return false }
            return !(1950...2049).contains(time.year)
        }
    }
}

extension IETF.RFC.`5280`.Time: Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool {
        let lhsComponents = [lhs.year, lhs.month, lhs.day, lhs.hours, lhs.minutes, lhs.seconds]
        let rhsComponents = [rhs.year, rhs.month, rhs.day, rhs.hours, rhs.minutes, rhs.seconds]
        if lhsComponents == rhsComponents {
            return lhs.fractionalSeconds < rhs.fractionalSeconds
        }
        return lhsComponents.lexicographicallyPrecedes(rhsComponents)
    }
}

extension IETF.RFC.`5280`.Time: ISO.`8825`.`1`.DER.Parseable, ISO.`8825`.`1`.DER.Serializable {
    public init(derEncoded node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) {
        switch node.identifier {
        case ISO.`8824`.`1`.UTCTime.defaultIdentifier:
            self = .utcTime(try ISO.`8824`.`1`.UTCTime(derEncoded: node))

        case ISO.`8824`.`1`.GeneralizedTime.defaultIdentifier:
            self = .generalTime(try ISO.`8824`.`1`.GeneralizedTime(derEncoded: node))

        default:
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) {
        switch self {
        case .utcTime(let time):
            try coder.serialize(time)

        case .generalTime(let time):
            try coder.serialize(time)
        }
    }
}
