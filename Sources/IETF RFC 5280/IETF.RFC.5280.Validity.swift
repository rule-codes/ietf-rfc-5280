public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct Validity: Hashable {
        public var notBefore: IETF.RFC.`5280`.Time
        public var notAfter: IETF.RFC.`5280`.Time

        public init(notBefore: IETF.RFC.`5280`.Time, notAfter: IETF.RFC.`5280`.Time) {
            self.notBefore = notBefore
            self.notAfter = notAfter
        }
    }
}

extension IETF.RFC.`5280`.Validity {
    public var hasNoWellDefinedExpiration: Bool {
        guard case .generalTime(let time) = self.notAfter else { return false }
        return time.year == 9999
            && time.month == 12
            && time.day == 31
            && time.hours == 23
            && time.minutes == 59
            && time.seconds == 59
            && time.rawFractionalSeconds.isEmpty
    }
}

extension IETF.RFC.`5280`.Validity: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            let notBefore = try IETF.RFC.`5280`.Time(derEncoded: &nodes)
            let notAfter = try IETF.RFC.`5280`.Time(derEncoded: &nodes)
            return Self(notBefore: notBefore, notAfter: notAfter)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            try coder.serialize(self.notBefore)
            try coder.serialize(self.notAfter)
        }
    }
}
