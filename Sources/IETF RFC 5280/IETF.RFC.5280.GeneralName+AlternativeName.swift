private import Byte
private import IETF_RFC_3986
private import ISO_8824_1

extension IETF.RFC.`5280`.SubjectAlternativeName {
    public var isRFC5280Conformant: Bool {
        !self.names.isEmpty && self.names.allSatisfy(\.isAllowedAsAlternativeName)
    }
}

extension IETF.RFC.`5280`.IssuerAlternativeName {
    public var isRFC5280Conformant: Bool {
        !self.names.isEmpty && self.names.allSatisfy(\.isAllowedAsAlternativeName)
    }
}

extension IETF.RFC.`5280`.GeneralName {
    var isAllowedAsAlternativeName: Bool {
        switch self {
        case .rfc822Name(let name):
            return !name.bytes.isEmpty

        case .dNSName(let name):
            return !name.bytes.isEmpty && String(name) != " "

        case .uniformResourceIdentifier(let name):
            do throws(IETF.RFC.`3986`.Error) {
                return !(try IETF.RFC.`3986`.URI(ascii: name.bytes.lazy.map { Byte($0) })).isRelative
            } catch {
                return false
            }

        case .iPAddress(let address):
            return address.bytes.count == 4 || address.bytes.count == 16

        case .directoryName(let name):
            return !name.isEmpty

        case .otherName, .x400Address, .ediPartyName, .registeredID:
            return true
        }
    }
}
