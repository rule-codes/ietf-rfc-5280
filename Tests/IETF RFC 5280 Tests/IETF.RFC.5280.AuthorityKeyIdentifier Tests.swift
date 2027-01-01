import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.AuthorityKeyIdentifier Tests` {}

extension `IETF.RFC.5280.AuthorityKeyIdentifier Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.AuthorityKeyIdentifier Tests`.Test.Unit {

    @Test
    func `Serializes a keyIdentifier-only value to the known DER bytes`() throws {
        let aki = IETF.RFC.`5280`.AuthorityKeyIdentifier(
            keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x02, 0x03, 0x04])
        )
        let fixture: [UInt8] = [0x30, 0x06, 0x80, 0x04, 0x01, 0x02, 0x03, 0x04]
        #expect(try derBytes(of: aki) == fixture)
        #expect(try IETF.RFC.`5280`.AuthorityKeyIdentifier(derEncoded: fixture) == aki)
    }

    @Test(.tags(.`section 4.2.1.1`))
    func `Round-trips all three fields`() throws {
        let aki = IETF.RFC.`5280`.AuthorityKeyIdentifier(
            keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: [0xde, 0xad, 0xbe, 0xef]),
            authorityCertIssuer: [.dNSName(ISO.`8824`.`1`.IA5String("ca.example.com"))],
            authorityCertSerialNumber: IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(5))
        )
        #expect(try roundTrips(aki))
    }

    @Test
    func `An empty value round-trips as an empty SEQUENCE`() throws {
        let aki = IETF.RFC.`5280`.AuthorityKeyIdentifier()
        #expect(try derBytes(of: aki) == [0x30, 0x00])
        #expect(try IETF.RFC.`5280`.AuthorityKeyIdentifier(derEncoded: [0x30, 0x00]) == aki)
    }
}

extension `IETF.RFC.5280.AuthorityKeyIdentifier Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.2.1.1`))
    func `The extension bridge defaults to non-critical`() throws {
        let aki = IETF.RFC.`5280`.AuthorityKeyIdentifier(
            keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: [0x01, 0x02])
        )
        let certificateExtension = try aki.makeExtension()
        #expect(!certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.authorityKeyIdentifier)
        #expect(try IETF.RFC.`5280`.AuthorityKeyIdentifier(certificateExtension) == aki)
    }

    @Test
    func `An empty authorityCertIssuer is refused on parse and serialize`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.AuthorityKeyIdentifier(derEncoded: [0x30, 0x02, 0xa1, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.AuthorityKeyIdentifier(authorityCertIssuer: []))
        }
    }
}
