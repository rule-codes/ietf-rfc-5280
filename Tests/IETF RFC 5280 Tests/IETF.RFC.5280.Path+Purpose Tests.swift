import IETF_RFC_5280
import ISO_8824_1
import Testing

@Suite
struct `IETF.RFC.5280.Path+Purpose Tests` {
    private typealias ID = IETF.RFC.`5280`.ExtendedKeyUsage.ID

    private static func certificate(
        purposes: [ISO.`8824`.`1`.ObjectIdentifier]?
    ) throws -> IETF.RFC.`5280`.Certificate {
        var extensions: [IETF.RFC.`5280`.Extension] = []
        if let purposes {
            extensions.append(try IETF.RFC.`5280`.ExtendedKeyUsage(purposes).makeExtension())
        }
        return try IETF.RFC.`5280`.Certificate(
            tbsCertificate: try Sample.certificate(extensions),
            signatureAlgorithm: Sample.algorithm,
            signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
        )
    }

    @Test
    func `A path permits a purpose only when each authority that names purposes names it`() throws {
        let server = try Self.certificate(purposes: [ID.serverAuth])
        let unnamed = try Self.certificate(purposes: nil)
        let every = try Self.certificate(purposes: [ID.anyExtendedKeyUsage])
        let mail = try Self.certificate(purposes: [ID.emailProtection])
        #expect(try IETF.RFC.`5280`.Path([unnamed, server]).permits(ID.serverAuth))
        #expect(try IETF.RFC.`5280`.Path([every, server]).permits(ID.serverAuth))
        #expect(try !IETF.RFC.`5280`.Path([mail, server]).permits(ID.serverAuth))
        #expect(try !IETF.RFC.`5280`.Path([unnamed, mail]).permits(ID.serverAuth))
        #expect(try !IETF.RFC.`5280`.Path([]).permits(ID.serverAuth))
    }
}
