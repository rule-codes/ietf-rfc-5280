public import ISO_8824_1
public import ISO_8825_1

extension IETF.RFC.`5280` {
    @frozen public struct UserNotice: Hashable {
        public var noticeRef: IETF.RFC.`5280`.NoticeReference?

        public var explicitText: IETF.RFC.`5280`.DisplayText?

        public init(noticeRef: IETF.RFC.`5280`.NoticeReference? = nil, explicitText: IETF.RFC.`5280`.DisplayText? = nil) {
            self.noticeRef = noticeRef
            self.explicitText = explicitText
        }
    }
}

extension IETF.RFC.`5280`.UserNotice {
    public var isRFC5280Conformant: Bool {
        guard self.noticeRef == nil else { return false }
        guard let explicitText = self.explicitText else { return true }
        return explicitText.isRFC5280Conformant
    }
}

extension IETF.RFC.`5280`.UserNotice: ISO.`8825`.`1`.DER.ImplicitlyTaggable {
    public static var defaultIdentifier: ISO.`8824`.`1`.Identifier {
        .sequence
    }

    public init(derEncoded node: ISO.`8825`.`1`.Node, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        self = try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> Self in
            var noticeRef: IETF.RFC.`5280`.NoticeReference?
            var explicitText: IETF.RFC.`5280`.DisplayText?
            while let child = nodes.next() {
                if child.identifier == IETF.RFC.`5280`.NoticeReference.defaultIdentifier, noticeRef == nil, explicitText == nil {
                    noticeRef = try IETF.RFC.`5280`.NoticeReference(derEncoded: child)
                } else {
                    explicitText = try IETF.RFC.`5280`.DisplayText(derEncoded: child)
                }
            }
            return Self(noticeRef: noticeRef, explicitText: explicitText)
        }
    }

    public func serialize(into coder: inout ISO.`8825`.`1`.DER.Serializer, withIdentifier identifier: ISO.`8824`.`1`.Identifier) throws(ISO.`8824`.`1`.Error) {
        try coder.appendConstructedNode(identifier: identifier) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            if let noticeRef = self.noticeRef {
                try coder.serialize(noticeRef)
            }
            if let explicitText = self.explicitText {
                try coder.serialize(explicitText)
            }
        }
    }
}
