public import ISO_8824
public import ISO_8825

extension IETF.RFC.`5280` {
    @frozen public struct NoticeReference: Hashable, Sendable {
        public var organization: IETF.RFC.`5280`.DisplayText

        public var noticeNumbers: [Int]

        public init(organization: IETF.RFC.`5280`.DisplayText, noticeNumbers: [Int]) {
            self.organization = organization
            self.noticeNumbers = noticeNumbers
        }
    }
}

extension IETF.RFC.`5280`.NoticeReference: ISO.`8825`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.Node, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        self = try ISO.`8825`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.Node.Collection.Iterator) throws(ISO.`8824`.Error) -> Self in
            let organization = try IETF.RFC.`5280`.DisplayText(derEncoded: &nodes)
            let noticeNumbers = try ISO.`8825`.DER.sequence(of: Int.self, identifier: .sequence, nodes: &nodes)
            return Self(organization: organization, noticeNumbers: noticeNumbers)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.DER.Serializer, withIdentifier identifier: ISO.`8824`.Identifier) throws(ISO.`8824`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
            try coder.serialize(self.organization)
            try coder.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.DER.Serializer) throws(ISO.`8824`.Error) in
                for number in self.noticeNumbers {
                    try coder.serialize(number)
                }
            }
        }
    }
}
