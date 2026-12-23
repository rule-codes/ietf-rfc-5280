private import Byte
public import IETF_RFC_4291
public import IETF_RFC_791
public import ISO_8824_1

extension IETF.RFC.`5280`.NameConstraints {
    @frozen public enum IPAddress: Hashable {
        case v4(base: IETF.RFC.`791`.IPv4.Address, mask: IETF.RFC.`791`.IPv4.Address)
        case v6(base: IETF.RFC.`4291`.IPv6.Address, mask: IETF.RFC.`4291`.IPv6.Address)
    }
}

extension IETF.RFC.`5280`.NameConstraints.IPAddress {
    static func relation(
        of name: ISO.`8824`.`1`.OctetString,
        to constraint: ISO.`8824`.`1`.OctetString
    ) -> IETF.RFC.`5280`.GeneralSubtree.Relation {
        guard name.bytes.count == 4 || name.bytes.count == 16 else { return .unclear }
        do throws(ISO.`8824`.`1`.Error) {
            let range = try Self(constraint: constraint)
            guard range.isCIDRConformant else { return .unclear }
            return range.contains(name.bytes) ? .inside : .outside
        } catch {
            return .unclear
        }
    }

    public init(constraint: ISO.`8824`.`1`.OctetString) throws(ISO.`8824`.`1`.Error) {
        let octets = constraint.bytes
        switch octets.count {
        case 8:
            self = .v4(base: Self.ipv4(octets.prefix(4)), mask: Self.ipv4(octets.suffix(4)))

        case 32:
            do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
                self = .v6(
                    base: try IETF.RFC.`4291`.IPv6.Address(binary: Self.byteDomain(octets.prefix(16))),
                    mask: try IETF.RFC.`4291`.IPv6.Address(binary: Self.byteDomain(octets.suffix(16)))
                )
            } catch {
                throw ISO.`8824`.`1`.Error.invalidASN1Object(reason: "Malformed IPv6 iPAddress name constraint")
            }

        default:
            throw ISO.`8824`.`1`.Error.invalidASN1Object(
                reason: "An iPAddress name constraint is 8 octets (IPv4) or 32 octets (IPv6); got \(octets.count)"
            )
        }
    }

    public var isIPv4: Bool {
        if case .v4 = self { return true }
        return false
    }

    public func contains(_ address: IETF.RFC.`791`.IPv4.Address) -> Bool {
        guard case .v4(let base, let mask) = self else { return false }
        let maskBits = Self.hostOrder(mask)
        return Self.hostOrder(address) & maskBits == Self.hostOrder(base) & maskBits
    }

    public func contains(_ address: IETF.RFC.`4291`.IPv6.Address) -> Bool {
        guard case .v6(let base, let mask) = self else { return false }
        let maskBits = Self.hostOrder(mask)
        return Self.hostOrder(address) & maskBits == Self.hostOrder(base) & maskBits
    }

    public func contains(_ address: ArraySlice<UInt8>) -> Bool {
        switch self {
        case .v4:
            guard address.count == 4 else { return false }
            return self.contains(Self.ipv4(address))

        case .v6:
            guard address.count == 16 else { return false }
            do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
                return self.contains(try IETF.RFC.`4291`.IPv6.Address(binary: Self.byteDomain(address)))
            } catch {
                return false
            }
        }
    }

    private static func ipv4(_ octets: ArraySlice<UInt8>) -> IETF.RFC.`791`.IPv4.Address {
        let first = octets.startIndex
        return IETF.RFC.`791`.IPv4.Address(
            Byte(octets[first]),
            Byte(octets[first + 1]),
            Byte(octets[first + 2]),
            Byte(octets[first + 3])
        )
    }

    private static func byteDomain(_ octets: ArraySlice<UInt8>) -> some Swift.Collection<Byte> {
        octets.lazy.map { Byte($0) }
    }

    public var isCIDRConformant: Bool {
        switch self {
        case .v4(_, let mask):
            return Self.isContiguous(Self.hostOrder(mask))

        case .v6(_, let mask):
            return Self.isContiguous(Self.hostOrder(mask))
        }
    }

    public var prefixLength: Int? {
        guard self.isCIDRConformant else { return nil }
        switch self {
        case .v4(_, let mask):
            return Self.hostOrder(mask).nonzeroBitCount

        case .v6(_, let mask):
            return Self.hostOrder(mask).nonzeroBitCount
        }
    }

    private static func isContiguous(_ mask: some FixedWidthInteger) -> Bool {
        let inverted = ~mask
        return (inverted &+ 1) & inverted == 0
    }

    private static func hostOrder(_ address: IETF.RFC.`791`.IPv4.Address) -> UInt32 {
        let octets = address.octets
        return UInt32(octets.0.underlying) << 24
            | UInt32(octets.1.underlying) << 16
            | UInt32(octets.2.underlying) << 8
            | UInt32(octets.3.underlying)
    }

    private static func hostOrder(_ address: IETF.RFC.`4291`.IPv6.Address) -> UInt128 {
        let segments = address.segments
        let high =
            UInt64(segments.0) << 48
            | UInt64(segments.1) << 32
            | UInt64(segments.2) << 16
            | UInt64(segments.3)
        let low =
            UInt64(segments.4) << 48
            | UInt64(segments.5) << 32
            | UInt64(segments.6) << 16
            | UInt64(segments.7)
        return UInt128(high) << 64 | UInt128(low)
    }
}
