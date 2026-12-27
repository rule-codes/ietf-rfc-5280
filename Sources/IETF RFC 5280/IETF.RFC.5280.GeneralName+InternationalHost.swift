internal import IETF_RFC_3986
private import IETF_RFC_5890

extension IETF.RFC.`5280`.GeneralName {
    static func withASCIIHost(_ uri: IETF.RFC.`3986`.URI) -> IETF.RFC.`3986`.URI {
        guard case .registeredName(let host) = uri.host, let ascii = uri.host.flatMap(Self.asciiName) else { return uri }
        let value = uri.value
        guard let slashes = value.firstRange(of: "//") else { return uri }
        let rest = value[slashes.upperBound...]
        let authority = rest.prefix { $0 != "/" && $0 != "?" && $0 != "#" }
        let start = authority.utf8.lastIndex(of: UInt8(ascii: "@")).map { authority.utf8.index(after: $0) } ?? authority.startIndex
        let end = value.utf8.index(start, offsetBy: host.utf8.count)
        return IETF.RFC.`3986`.URI(unchecked: String(value[..<start]) + ascii + String(value[end...]))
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
