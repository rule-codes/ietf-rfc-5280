private import Byte
internal import IETF_RFC_1123
private import IETF_RFC_5321
internal import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280`.NameConstraints {
    enum RFC822Name {}
}

extension IETF.RFC.`5280`.NameConstraints.RFC822Name {
    static func relation(
        of name: ISO.`8824`.`1`.IA5String,
        to constraint: ISO.`8824`.`1`.IA5String
    ) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard let mailbox = Self.mailbox(name) else { return .unclear }
        guard constraint.bytes.contains(UInt8(ascii: "@")) else {
            return IETF.RFC.`5280`.NameConstraints.URI.relation(ofHost: mailbox.domain, to: String(constraint))
        }
        guard let constraint = Self.mailbox(constraint) else { return .unclear }
        guard mailbox.domain == constraint.domain else { return .outside }
        if mailbox.localPart.description == constraint.localPart.description { return .inside }
        let isQuoted = mailbox.localPart.description.first == "\"" || constraint.localPart.description.first == "\""
        return isQuoted ? .unclear : .outside
    }

    static func relation(
        ofSmtpUTF8Mailbox value: ISO.`8825`.`1`.`Any`,
        to constraint: ISO.`8824`.`1`.IA5String
    ) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard let host = Self.host(ofSmtpUTF8Mailbox: value) else { return .unclear }
        guard constraint.bytes.contains(UInt8(ascii: "@")) else {
            return IETF.RFC.`5280`.NameConstraints.URI.relation(ofHost: host, to: String(constraint))
        }
        guard let constraint = Self.mailbox(constraint) else { return .unclear }
        return host == constraint.domain ? .unclear : .outside
    }

    private static func host(ofSmtpUTF8Mailbox value: ISO.`8825`.`1`.`Any`) -> IETF.RFC.`1123`.Domain? {
        let name = IETF.RFC.`5280`.OtherName(typeID: IETF.RFC.`5280`.OtherName.smtpUTF8Mailbox, value: value)
        guard let mailbox = name.mailbox, let at = mailbox.lastIndex(of: "@"), at != mailbox.startIndex else { return nil }
        return IETF.RFC.`5280`.NameConstraints.URI.domain(mailbox[mailbox.index(after: at)...])
    }

    static func isMailbox(_ name: ISO.`8824`.`1`.IA5String) -> Bool {
        do throws(IETF.RFC.`5321`.Mailbox.Error) {
            _ = try IETF.RFC.`5321`.Mailbox(ascii: name.bytes.lazy.map { Byte($0) })
            return true
        } catch {
            return false
        }
    }

    private static func mailbox(_ name: ISO.`8824`.`1`.IA5String) -> IETF.RFC.`5321`.EmailAddress? {
        guard name.bytes.contains(UInt8(ascii: "@")), !name.bytes.contains(UInt8(ascii: "<")) else { return nil }
        do throws(IETF.RFC.`5321`.EmailAddress.Error) {
            return try IETF.RFC.`5321`.EmailAddress(ascii: name.bytes.lazy.map { Byte($0) })
        } catch {
            return nil
        }
    }
}
