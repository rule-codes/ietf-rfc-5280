internal import IETF_RFC_3986
private import IETF_RFC_5890

extension IETF.RFC.`5280`.GeneralName {
    static func withASCIIHost(_ uri: IETF.RFC.`3986`.URI) -> IETF.RFC.`3986`.URI {
        guard let written = uri.writtenHost?.text, let ascii = uri.host.flatMap(Self.asciiName) else { return uri }
        let opening = uri.userinfo.map { "//\($0.description)@" } ?? "//"
        let replaced = opening + written
        let scheme = uri.value.utf8.prefix { $0 != UInt8(ascii: "/") }
        let authority = uri.value.utf8.dropFirst(scheme.count)
        guard authority.starts(with: replaced.utf8) else { return uri }
        let rest = authority.dropFirst(replaced.utf8.count)
        return IETF.RFC.`3986`.URI(
            unchecked: String(decoding: scheme, as: UTF8.self) + opening + ascii + String(decoding: rest, as: UTF8.self)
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
