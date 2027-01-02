public import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280`.AttributeTypeAndValue {
    public static func characterLimit(for type: ISO.`8824`.`1`.ObjectIdentifier) -> ClosedRange<Int>? {
        typealias Names = ISO.`8824`.`1`.ObjectIdentifier.NameAttributes
        return switch type {
        case Names.name, Names.surname, Names.givenName, Names.initials, Names.generationQualifier: 1...32768
        case Names.commonName, Names.organizationName, Names.organizationalUnitName, Names.title, Names.serialNumber: 1...64
        case Names.localityName, Names.stateOrProvinceName, Names.pseudonym: 1...128
        case Names.countryName: 2...2
        case Names.emailAddress: 1...255
        default: nil
        }
    }

    public var isRFC5280Conformant: Bool {
        typealias Names = ISO.`8824`.`1`.ObjectIdentifier.NameAttributes
        do throws(ISO.`8824`.`1`.Error) {
            let count: Int
            switch self.type {
            case Names.countryName, Names.serialNumber, Names.dnQualifier:
                count = try ISO.`8824`.`1`.PrintableString(asn1Any: self.value).bytes.count

            case Names.emailAddress, Names.domainComponent:
                count = try ISO.`8824`.`1`.IA5String(asn1Any: self.value).bytes.count

            default:
                guard Self.characterLimit(for: self.type) != nil else { return true }
                let string = try self.directoryStringValue()
                count =
                    if case .teletexString(let teletex) = string {
                        teletex.bytes.count
                    } else {
                        string.scalars().count
                    }
            }
            return Self.characterLimit(for: self.type)?.contains(count) ?? true
        } catch {
            return false
        }
    }
}

extension IETF.RFC.`5280`.Name {
    public var isRFC5280Conformant: Bool {
        self.rdnSequence.allSatisfy { $0.attributes.allSatisfy { $0.isRFC5280Conformant } }
    }
}
