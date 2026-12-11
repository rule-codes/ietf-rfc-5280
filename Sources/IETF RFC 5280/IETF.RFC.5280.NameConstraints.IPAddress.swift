private import Byte
public import IETF_RFC_4291
public import IETF_RFC_791
public import ISO_8824

extension IETF.RFC.`5280`.NameConstraints {
    @frozen public enum IPAddress: Hashable, Sendable {
        case v4(base: IETF.RFC.`791`.IPv4.Address, mask: IETF.RFC.`791`.IPv4.Address)
        case v6(base: IETF.RFC.`4291`.IPv6.Address, mask: IETF.RFC.`4291`.IPv6.Address)
    }
}

extension IETF.RFC.`5280`.NameConstraints.IPAddress {
    public init(constraint: ISO.`8824`.OctetString) throws(ISO.`8824`.Error) {
        let octets = constraint.bytes
        switch octets.count {
        case 8:
            do throws(IETF.RFC.`791`.IPv4.Address.Error) {
                self = .v4(
                    base: try IETF.RFC.`791`.IPv4.Address(binary: Self.byteDomain(octets.prefix(4))),
                    mask: try IETF.RFC.`791`.IPv4.Address(binary: Self.byteDomain(octets.suffix(4)))
                )
            } catch {
                throw ISO.`8824`.Error.invalidASN1Object(reason: "Malformed IPv4 iPAddress name constraint")
            }

        case 32:
            do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
                self = .v6(
                    base: try IETF.RFC.`4291`.IPv6.Address(binary: Self.byteDomain(octets.prefix(16))),
                    mask: try IETF.RFC.`4291`.IPv6.Address(binary: Self.byteDomain(octets.suffix(16)))
                )
            } catch {
                throw ISO.`8824`.Error.invalidASN1Object(reason: "Malformed IPv6 iPAddress name constraint")
            }

        default:
            throw ISO.`8824`.Error.invalidASN1Object(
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
        let pairs = zip(
            zip(Self.segments(of: address), Self.segments(of: base)),
            Self.segments(of: mask)
        )
        return pairs.allSatisfy { segments, maskSegment in
            segments.0 & maskSegment == segments.1 & maskSegment
        }
    }

    public func contains(_ address: ArraySlice<UInt8>) -> Bool {
        switch self {
        case .v4:
            do throws(IETF.RFC.`791`.IPv4.Address.Error) {
                return self.contains(try IETF.RFC.`791`.IPv4.Address(binary: Self.byteDomain(address)))
            } catch {
                return false
            }

        case .v6:
            do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
                return self.contains(try IETF.RFC.`4291`.IPv6.Address(binary: Self.byteDomain(address)))
            } catch {
                return false
            }
        }
    }

    private static func byteDomain(_ octets: some Swift.Sequence<UInt8>) -> [Byte] {
        octets.map { Byte($0) }
    }

    public var isCIDRConformant: Bool {
        switch self {
        case .v4(_, let mask):
            return Self.isContiguous(UInt64(Self.hostOrder(mask)) << 32)

        case .v6(_, let mask):
            let segments = Self.segments(of: mask)
            let high = segments[0..<4].reduce(UInt64(0)) { $0 << 16 | UInt64($1) }
            let low = segments[4..<8].reduce(UInt64(0)) { $0 << 16 | UInt64($1) }
            return low == 0 ? Self.isContiguous(high) : high == .max && Self.isContiguous(low)
        }
    }

    public var prefixLength: Int? {
        guard self.isCIDRConformant else { return nil }
        switch self {
        case .v4(_, let mask):
            return Self.hostOrder(mask).nonzeroBitCount

        case .v6(_, let mask):
            return Self.segments(of: mask).reduce(0) { $0 + $1.nonzeroBitCount }
        }
    }

    private static func isContiguous(_ mask: UInt64) -> Bool {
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

    private static func segments(of address: IETF.RFC.`4291`.IPv6.Address) -> [UInt16] {
        let segments = address.segments
        return [
            segments.0, segments.1, segments.2, segments.3,
            segments.4, segments.5, segments.6, segments.7,
        ]
    }
}
