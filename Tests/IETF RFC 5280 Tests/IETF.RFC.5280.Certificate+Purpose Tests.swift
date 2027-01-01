import IETF_RFC_5280
import ISO_8824_1
import ISO_8825_1
import Testing

@Suite
struct `IETF.RFC.5280.Certificate+Purpose Tests` {}

private func certificate(
    purposes: [ISO.`8824`.`1`.ObjectIdentifier]?,
    usage: IETF.RFC.`5280`.KeyUsage? = nil
) throws(ISO.`8824`.`1`.Error) -> IETF.RFC.`5280`.Certificate {
    let source = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.leaf)
    var tbs = source.tbsCertificate
    tbs.extensions = []
    if let purposes {
        tbs.extensions.append(try IETF.RFC.`5280`.ExtendedKeyUsage(purposes).makeExtension())
    }
    if let usage {
        tbs.extensions.append(try usage.makeExtension())
    }
    return try IETF.RFC.`5280`.Certificate(
        tbsCertificate: tbs,
        signatureAlgorithm: source.signatureAlgorithm,
        signatureValue: source.signatureValue
    )
}

private func usage(
    _ set: (inout IETF.RFC.`5280`.KeyUsage) -> Void
) -> IETF.RFC.`5280`.KeyUsage {
    var usage = IETF.RFC.`5280`.KeyUsage()
    set(&usage)
    return usage
}

extension `IETF.RFC.5280.Certificate+Purpose Tests` {
    private typealias ID = IETF.RFC.`5280`.ExtendedKeyUsage.ID

    @Test
    func `Without extendedKeyUsage a purpose is permitted and not designated`() throws {
        let plain = try certificate(purposes: nil)
        #expect(try plain.permits(ID.serverAuth))
        #expect(try !plain.designates(ID.serverAuth))
    }

    @Test(.tags(.`section 4.2.1.12`))
    func `extendedKeyUsage permits only the purposes it lists`() throws {
        let client = try certificate(purposes: [ID.clientAuth])
        #expect(try client.permits(ID.clientAuth))
        #expect(try client.designates(ID.clientAuth))
        #expect(try !client.permits(ID.serverAuth))
    }

    @Test(.tags(.`section 4.2.1.12`))
    func `anyExtendedKeyUsage permits every purpose and designates none`() throws {
        let unrestricted = try certificate(purposes: [ID.anyExtendedKeyUsage])
        #expect(try unrestricted.permits(ID.serverAuth))
        #expect(try !unrestricted.designates(ID.serverAuth))
    }

    @Test(.tags(.`section 4.2.1.12`))
    func `A keyUsage that no purpose fits permits none`() throws {
        let signer = usage { $0.keyCertSign = true }
        #expect(try !certificate(purposes: nil, usage: signer).permits(ID.serverAuth))
        #expect(try !certificate(purposes: [ID.serverAuth], usage: signer).designates(ID.serverAuth))
    }

    @Test(.tags(.`section 4.2.1.12`))
    func `Each purpose takes the keyUsage bits of RFC 5280 and errata 5802 and 6414`() throws {
        let encipherment = usage { $0.keyEncipherment = true }
        let agreement = usage { $0.keyAgreement = true }
        let commitment = usage { $0.nonRepudiation = true }
        let both = usage {
            $0.digitalSignature = true
            $0.keyAgreement = true
        }
        #expect(try certificate(purposes: nil, usage: encipherment).permits(ID.serverAuth))
        #expect(try certificate(purposes: nil, usage: both).permits(ID.serverAuth))
        #expect(try !certificate(purposes: nil, usage: encipherment).permits(ID.clientAuth))
        #expect(try certificate(purposes: nil, usage: agreement).permits(ID.clientAuth))
        #expect(try !certificate(purposes: nil, usage: agreement).permits(ID.codeSigning))
        #expect(try certificate(purposes: nil, usage: commitment).permits(ID.ocspSigning))
        #expect(try certificate(purposes: nil, usage: commitment).permits(ID.timeStamping))
        #expect(try !certificate(purposes: nil, usage: commitment).permits(ID.serverAuth))
    }
}

extension `IETF.RFC.5280.Certificate+Purpose Tests` {
    @Test
    func `Mail protection takes each of its four key usages, and another purpose any`() throws {
        func certificate(_ bit: WritableKeyPath<IETF.RFC.`5280`.KeyUsage, Bool>) throws -> IETF.RFC.`5280`.Certificate {
            try IETF.RFC.`5280`.Certificate(
                tbsCertificate: try Sample.certificate([try Sample.usage(bit)]),
                signatureAlgorithm: Sample.algorithm,
                signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
            )
        }
        let mail = IETF.RFC.`5280`.ExtendedKeyUsage.ID.emailProtection
        for bit: WritableKeyPath<IETF.RFC.`5280`.KeyUsage, Bool> in [\.digitalSignature, \.nonRepudiation, \.keyEncipherment, \.keyAgreement] {
            #expect(try certificate(bit).permits(mail))
        }
        #expect(try !certificate(\.cRLSign).permits(mail))
        #expect(try certificate(\.cRLSign).permits([1, 2, 3]))
    }
}

extension `IETF.RFC.5280.Certificate+Purpose Tests` {
    @Test
    func `Code signing takes only a key for digital signatures`() throws {
        for (bits, expected) in [(0x8000 as UInt16, true), (0x4000, false)] {
            let certificate = try IETF.RFC.`5280`.Certificate(
                tbsCertificate: try Sample.certificate([try IETF.RFC.`5280`.KeyUsage(rawValue: bits).makeExtension()]),
                signatureAlgorithm: Sample.algorithm,
                signatureValue: try ISO.`8824`.`1`.BitString(bytes: [0x00])
            )
            #expect(try certificate.permits(IETF.RFC.`5280`.ExtendedKeyUsage.ID.codeSigning) == expected)
        }
    }
}
