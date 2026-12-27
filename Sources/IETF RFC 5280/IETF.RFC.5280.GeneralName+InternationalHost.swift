internal import IETF_RFC_3986
private import IETF_RFC_5890

extension IETF.RFC.`5280`.GeneralName {
    static func withASCIIHost(_ uri: IETF.RFC.`3986`.URI) -> IETF.RFC.`3986`.URI {
        guard case .registeredName(let host) = uri.host, let ascii = uri.host.flatMap(Self.asciiName) else { return uri }
        let value = uri.value
        let units = value.utf8
        guard let colon = units.firstIndex(of: UInt8(ascii: ":")) else { return uri }
        let authorityStart = units.index(colon, offsetBy: 3)
        let authority = units[authorityStart...].prefix { $0 != UInt8(ascii: "/") && $0 != UInt8(ascii: "?") && $0 != UInt8(ascii: "#") }
        let start = authority.lastIndex(of: UInt8(ascii: "@")).map { authority.index(after: $0) } ?? authorityStart
        let end = units.index(start, offsetBy: host.utf8.count)
        return IETF.RFC.`3986`.URI(
            unchecked: String(decoding: units[..<start], as: UTF8.self) + ascii + String(decoding: units[end...], as: UTF8.self)
        )
    }

    private static func asciiName(of host: IETF.RFC.`3986`.URI.Host) -> String? {
        guard case .registeredName(let host) = host, host.utf8.contains(UInt8(ascii: "%")), let name = IETF.RFC.`3986`.percentDecodedText(host),
            !name.utf8.allSatisfy({ $0 < 0x80 })
        else { return nil }
        do throws(IETF.RFC.`5890`.IDNA.Error) {
            return try IETF.RFC.`5890`.IDNA.toASCII(name.lowercased())
        } catch {
            return nil
        }
    }
}
