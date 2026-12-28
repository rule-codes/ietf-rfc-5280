internal import IETF_RFC_3986
private import IETF_RFC_5890

extension IETF.RFC.`5280`.GeneralName {
    static func withASCIIHost(_ uri: IETF.RFC.`3986`.URI) -> IETF.RFC.`3986`.URI {
        guard let written = uri.writtenHost?.text, let ascii = uri.host.flatMap(Self.asciiName) else { return uri }
        let opening = uri.userinfo.map { "//\($0.description)@" } ?? "//"
        return IETF.RFC.`3986`.URI(unchecked: uri.value.replacing(opening + written, with: opening + ascii, maxReplacements: 1))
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
