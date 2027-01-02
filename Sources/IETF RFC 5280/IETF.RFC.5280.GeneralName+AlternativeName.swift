private import Byte
internal import IETF_RFC_1123
internal import IETF_RFC_3986
internal import ISO_8824_1

extension IETF.RFC.`5280`.SubjectAlternativeName {
    public var isRFC5280Conformant: Bool {
        !self.names.isEmpty && self.names.allSatisfy { $0.isAllowedAsAlternativeName }
    }
}

extension IETF.RFC.`5280`.IssuerAlternativeName {
    public var isRFC5280Conformant: Bool {
        !self.names.isEmpty && self.names.allSatisfy { $0.isAllowedAsAlternativeName }
    }
}

extension IETF.RFC.`5280`.GeneralName {
    var isAllowedAsAlternativeName: Bool {
        switch self {
        case .rfc822Name(let name):
            return IETF.RFC.`5280`.NameConstraints.RFC822Name.isMailbox(name)

        case .dNSName:
            return self.domain != nil || self.wildcardParent != nil

        case .uniformResourceIdentifier(let name):
            return Self.uri(name).map(Self.namesItsHost) ?? false

        case .iPAddress(let address):
            return address.bytes.count == 4 || address.bytes.count == 16

        case .directoryName(let name):
            return !name.isEmpty

        case .otherName, .x400Address, .ediPartyName, .registeredID:
            return true
        }
    }
}

extension IETF.RFC.`5280`.GeneralName {
    static func uri(_ name: ISO.`8824`.`1`.IA5String) -> IETF.RFC.`3986`.URI? {
        do throws(IETF.RFC.`3986`.Error) {
            let uri = try IETF.RFC.`3986`.URI(ascii: name.bytes.lazy.map { Byte($0) })
            return uri.isRelative ? nil : uri
        } catch {
            return nil
        }
    }

    private static func namesItsHost(_ uri: IETF.RFC.`3986`.URI) -> Bool {
        guard uri.authority != nil else { return !uri.path.isEmpty || uri.query != nil }
        return switch uri.host {
        case .registeredName(let host): IETF.RFC.`5280`.NameConstraints.URI.domain(host) != nil
        case .ipv4, .ipv6: true
        case .ipvFuture, nil: false
        }
    }
}
