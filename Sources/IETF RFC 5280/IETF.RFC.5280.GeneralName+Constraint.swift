internal import IETF_RFC_1123
internal import ISO_8824_1

extension IETF.RFC.`5280`.GeneralName {
    var isAllowedAsConstraint: Bool {
        switch self {
        case .rfc822Name(let name) where name.bytes.contains(UInt8(ascii: "@")):
            return IETF.RFC.`5280`.NameConstraints.RFC822Name.isMailbox(name)

        case .rfc822Name(let name), .uniformResourceIdentifier(let name):
            return Self.isHostOrDomain(String(name))

        case .dNSName(let name):
            return name.bytes.isEmpty || self.domain != nil

        case .iPAddress(let range):
            do throws(ISO.`8824`.`1`.Error) {
                return try IETF.RFC.`5280`.NameConstraints.IPAddress(constraint: range).isCIDRConformant
            } catch {
                return false
            }

        case .otherName, .x400Address, .directoryName, .ediPartyName, .registeredID:
            return true
        }
    }

    private static func isHostOrDomain(_ constraint: String) -> Bool {
        let host = constraint.first == "." ? constraint.dropFirst() : constraint[...]
        return IETF.RFC.`5280`.NameConstraints.URI.domain(host) != nil
    }
}
