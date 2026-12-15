import Cardinal
import ISO_8824
import ISO_8825
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Path Tests` {}

extension `IETF.RFC.5280.Path Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct Integration {}
    }
}

private func certificate(_ bytes: [UInt8]) throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.Certificate {
    try IETF.RFC.`5280`.Certificate(derEncoded: bytes)
}

private func path(_ fixtures: [[UInt8]]) throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.Path {
    var certificates: [IETF.RFC.`5280`.Certificate] = []
    certificates.reserveCapacity(fixtures.count)
    for bytes in fixtures {
        certificates.append(try certificate(bytes))
    }
    return IETF.RFC.`5280`.Path(certificates)
}

private func time(_ year: Int, _ month: Int, _ day: Int) throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.Time {
    try IETF.RFC.`5280`.Time(
        ISO.`8824`.GeneralizedTime(year: year, month: month, day: day, hours: 12, minutes: 0, seconds: 0, fractionalSeconds: 0)
    )
}

private func testAnchor() throws(ISO.`8824`.Error) -> IETF.RFC.`5280`.TrustAnchor {
    IETF.RFC.`5280`.TrustAnchor(try certificate(Fixture.root))
}

private func accept(_: IETF.RFC.`5280`.Certificate, _: IETF.RFC.`5280`.SubjectPublicKeyInfo) -> Bool {
    true
}

private func failure(
    of path: IETF.RFC.`5280`.Path,
    from anchor: IETF.RFC.`5280`.TrustAnchor,
    at time: IETF.RFC.`5280`.Time
) -> IETF.RFC.`5280`.Path.Error? {
    do throws(IETF.RFC.`5280`.Path.Error) {
        try path.validate(from: anchor, at: time, verifying: accept)
        return nil
    } catch {
        return error
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Unit {
    @Test
    func `An empty path is refused`() throws {
        #expect(failure(of: IETF.RFC.`5280`.Path([]), from: try testAnchor(), at: try time(2027, 1, 1)) == .empty)
    }

    @Test
    func `A chain within its path lengths validates`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == nil)
    }

    @Test
    func `Each signature is checked with the key of its issuer`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        let anchor = try testAnchor()
        var keys: [IETF.RFC.`5280`.SubjectPublicKeyInfo] = []
        try chain.validate(from: anchor, at: try time(2027, 1, 1)) { _, key in
            keys.append(key)
            return true
        }
        #expect(
            keys == [
                anchor.subjectPublicKeyInfo,
                chain.certificates[0].tbsCertificate.subjectPublicKeyInfo,
                chain.certificates[1].tbsCertificate.subjectPublicKeyInfo,
            ]
        )
    }

    @Test
    func `A signature that does not verify is refused at its certificate`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.leaf])
        let refused = chain.certificates[1]
        #expect(throws: IETF.RFC.`5280`.Path.Error.signature(certificate: 1)) {
            try chain.validate(from: try testAnchor(), at: try time(2027, 1, 1)) { certificate, _ in
                certificate != refused
            }
        }
    }

    @Test
    func `A certificate outside its validity is refused`() throws {
        let anchor = try testAnchor()
        #expect(failure(of: try path([Fixture.expired]), from: anchor, at: try time(2027, 1, 1)) == .expired(certificate: 0))
        #expect(failure(of: try path([Fixture.expired]), from: anchor, at: try time(2026, 3, 1)) == nil)
        #expect(failure(of: try path([Fixture.ca1, Fixture.ca0, Fixture.leaf]), from: anchor, at: try time(2025, 1, 1)) == .notYetValid(certificate: 0))
    }

    @Test
    func `A certificate whose issuer is not the working issuer name is refused`() throws {
        #expect(failure(of: try path([Fixture.ca0, Fixture.leaf]), from: try testAnchor(), at: try time(2027, 1, 1)) == .issuer(certificate: 0))
        #expect(failure(of: try path([Fixture.ca1, Fixture.leaf]), from: try testAnchor(), at: try time(2027, 1, 1)) == .issuer(certificate: 1))
    }

    @Test
    func `A pathLenConstraint of zero allows no further CA below`() throws {
        let chain = try path([Fixture.ca1, Fixture.ca0, Fixture.ca0b, Fixture.leafb])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == .pathLength(certificate: 2))
    }

    @Test
    func `An intermediate without cA is refused`() throws {
        let chain = try path([Fixture.notca, Fixture.leafd])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == .notCertificateAuthority(certificate: 0))
    }

    @Test
    func `An intermediate whose keyUsage lacks keyCertSign is refused`() throws {
        let chain = try path([Fixture.canosign, Fixture.leafc])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1)) == .keyCertSign(certificate: 0))
    }

    @Test
    func `An unknown critical extension is refused`() throws {
        let chain = try path([Fixture.unknowncrit])
        #expect(
            failure(of: chain, from: try testAnchor(), at: try time(2027, 1, 1))
                == .criticalExtension(certificate: 0, extnID: [1, 3, 6, 1, 4, 1, 55555, 1])
        )
    }
}

extension `IETF.RFC.5280.Path Tests`.Test.Integration {
    @Test
    func `Let's Encrypt R10 validates from ISRG Root X1 within its validity`() throws {
        let anchor = IETF.RFC.`5280`.TrustAnchor(try certificate(Fixture.isrgRootX1))
        let chain = try path([Fixture.r10])
        #expect(failure(of: chain, from: anchor, at: try time(2025, 6, 1)) == nil)
        #expect(failure(of: chain, from: anchor, at: try time(2027, 6, 1)) == .expired(certificate: 0))
        #expect(failure(of: chain, from: anchor, at: try time(2024, 1, 1)) == .notYetValid(certificate: 0))
    }

    @Test
    func `Let's Encrypt R10 with pathLenConstraint zero admits no CA below it`() throws {
        let anchor = IETF.RFC.`5280`.TrustAnchor(try certificate(Fixture.isrgRootX1))
        var r10 = try certificate(Fixture.r10).tbsCertificate
        r10.subject = try certificate(Fixture.root).tbsCertificate.subject
        let renamed = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: r10,
            signatureAlgorithm: try certificate(Fixture.r10).signatureAlgorithm,
            signatureValue: try certificate(Fixture.r10).signatureValue
        )
        let chain = IETF.RFC.`5280`.Path([renamed, try certificate(Fixture.ca1), try certificate(Fixture.ca0)])
        #expect(failure(of: chain, from: anchor, at: try time(2026, 6, 1)) == .pathLength(certificate: 1))
    }

    @Test
    func `A trust anchor taken from another root refuses R10`() throws {
        let chain = try path([Fixture.r10])
        #expect(failure(of: chain, from: try testAnchor(), at: try time(2025, 6, 1)) == .issuer(certificate: 0))
    }
}
