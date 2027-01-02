private import Byte
public import IETF_RFC_1123
public import IETF_RFC_4291
public import IETF_RFC_791
import ISO_8824_1

extension IETF.RFC.`5280`.GeneralName {
    public var domain: IETF.RFC.`1123`.Domain? {
        guard case .dNSName(let name) = self else { return nil }
        return Self.domain(name.bytes)
    }

    public var wildcardParent: IETF.RFC.`1123`.Domain? {
        guard case .dNSName(let name) = self else { return nil }
        let prefix: [UInt8] = [UInt8(ascii: "*"), UInt8(ascii: ".")]
        let octets = name.bytes
        guard octets.starts(with: prefix) else { return nil }
        return Self.domain(octets.dropFirst(prefix.count))
    }

    public var ipv4Address: IETF.RFC.`791`.IPv4.Address? {
        guard case .iPAddress(let address) = self else { return nil }
        do throws(IETF.RFC.`791`.IPv4.Address.Error) {
            return try IETF.RFC.`791`.IPv4.Address(binary: address.bytes.map { Byte($0) })
        } catch {
            return nil
        }
    }

    public var ipv6Address: IETF.RFC.`4291`.IPv6.Address? {
        guard case .iPAddress(let address) = self else { return nil }
        do throws(IETF.RFC.`4291`.IPv6.Address.Error) {
            return try IETF.RFC.`4291`.IPv6.Address(binary: address.bytes.map { Byte($0) })
        } catch {
            return nil
        }
    }

    private static func domain(_ octets: ArraySlice<UInt8>) -> IETF.RFC.`1123`.Domain? {
        do throws(IETF.RFC.`1123`.Domain.Error) {
            return try IETF.RFC.`1123`.Domain(ascii: [Byte](bitPatterns: octets))
        } catch {
            return nil
        }
    }
}
