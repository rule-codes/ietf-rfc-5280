import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Certificate Tests` {}

extension `IETF.RFC.5280.Certificate Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct Integration {}
    }
}

extension `IETF.RFC.5280.Certificate Tests`.Test.Unit {
    @Test(.tags(.`section 4.1.1.3`))
    func `A certificate made from parts keeps the DER of its tbsCertificate`() throws {
        let r10 = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.r10)
        let rebuilt = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: r10.tbsCertificate,
            signatureAlgorithm: r10.signatureAlgorithm,
            signatureValue: r10.signatureValue
        )
        #expect(rebuilt.tbsCertificateBytes == (try derBytes(of: r10.tbsCertificate)))
        #expect(try derBytes(of: rebuilt) == Fixture.r10)
    }

    @Test(.tags(.`section 4.1`, .`section 4.1.1`, .`section 4.1.1.1`))
    func `A certificate without its signature is refused`() throws {
        let r10 = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.r10)
        var serializer = ISO.`8825`.`1`.DER.Serializer()
        try serializer.appendConstructedNode(identifier: .sequence) { (coder: inout ISO.`8825`.`1`.DER.Serializer) throws(ISO.`8824`.`1`.Error) in
            coder.serializeRawBytes(r10.tbsCertificateBytes)
            try coder.serialize(r10.signatureAlgorithm)
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            try IETF.RFC.`5280`.Certificate(derEncoded: serializer.serializedBytes)
        }
    }
}

extension `IETF.RFC.5280.Certificate Tests`.Test.Integration {
    @Test(.tags(.`section 4.1`, .`section 4.1.1`, .`section 4.1.1.1`))
    func `Let's Encrypt R10 decodes with the exact bytes of its tbsCertificate`() throws {
        let r10 = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.r10)
        #expect(r10.tbsCertificateBytes == Fixture.r10TBSCertificate)
        #expect(r10.tbsCertificate.version == .v3)
        #expect(r10.signatureAlgorithm.algorithm == [1, 2, 840, 113_549, 1, 1, 11])
        #expect(r10.hasConsistentSignatureAlgorithm)
        #expect(r10.signatureValue.bytes.count == 512)
        #expect(!r10.isSelfIssued)
        #expect(try derBytes(of: r10) == Fixture.r10)
    }

    @Test(.tags(.`section 4.1.1.2`, .`section 4.1.2.3`))
    func `A certificate whose two signature algorithms differ is not consistent`() throws {
        let r10 = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.r10)
        var tbs = r10.tbsCertificate
        tbs.signature = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 2, 840, 113_549, 1, 1, 12])
        let mismatched = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: tbs,
            signatureAlgorithm: r10.signatureAlgorithm,
            signatureValue: r10.signatureValue
        )
        #expect(!mismatched.hasConsistentSignatureAlgorithm)
    }

    @Test(.tags(.`section 4.1.2.4`))
    func `ISRG Root X1 is self-issued and issues R10`() throws {
        let root = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.isrgRootX1)
        let r10 = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.r10)
        #expect(root.isSelfIssued)
        #expect(r10.tbsCertificate.issuer == root.tbsCertificate.subject)
        #expect(try derBytes(of: root) == Fixture.isrgRootX1)
    }

    @Test(.tags(.`section 6.1`))
    func `An unsigned certificate is not self-issued, whatever its issuer`() throws {
        let root = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.isrgRootX1)
        let unsigned = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 3, 6, 1, 5, 5, 7, 6, 36])
        var tbs = root.tbsCertificate
        tbs.signature = unsigned
        let certificate = try IETF.RFC.`5280`.Certificate(
            tbsCertificate: tbs,
            signatureAlgorithm: unsigned,
            signatureValue: ISO.`8824`.`1`.BitString(bytes: [])
        )
        #expect(certificate.tbsCertificate.issuer == certificate.tbsCertificate.subject)
        #expect(!certificate.isSelfIssued)
    }

    @Test(.tags(.`section 4.1.1.3`))
    func `A certificate signed with ECDSA round-trips`() throws {
        let leaf = try IETF.RFC.`5280`.Certificate(derEncoded: Fixture.leaf)
        #expect(leaf.signatureAlgorithm.algorithm == [1, 2, 840, 10045, 4, 3, 2])
        #expect(try derBytes(of: leaf) == Fixture.leaf)
    }
}
