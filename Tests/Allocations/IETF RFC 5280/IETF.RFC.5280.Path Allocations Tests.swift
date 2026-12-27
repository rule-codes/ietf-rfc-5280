#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5280
    import ISO_8824_1
    import ISO_8825_1
    import Testing
    import Time

    extension Allocations {
        private static func attribute(
            _ type: ISO.`8824`.`1`.ObjectIdentifier,
            _ value: some ISO.`8825`.`1`.DER.Serializable
        ) throws -> IETF.RFC.`5280`.AttributeTypeAndValue {
            IETF.RFC.`5280`.AttributeTypeAndValue(type: type, value: try ISO.`8825`.`1`.`Any`(erasing: value))
        }

        private static func certificate() throws -> IETF.RFC.`5280`.TBSCertificate {
            let algorithm = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: [1, 2, 3])
            let name = IETF.RFC.`5280`.Name([
                IETF.RFC.`5280`.RelativeDistinguishedName([try Self.attribute([2, 5, 4, 3], ISO.`8824`.`1`.UTF8String("a"))])
            ])
            let time = try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: 1))
            return IETF.RFC.`5280`.TBSCertificate(
                version: .v3,
                serialNumber: IETF.RFC.`5280`.Certificate.SerialNumber(bytes: [1]),
                signature: algorithm,
                issuer: name,
                validity: IETF.RFC.`5280`.Validity(notBefore: time, notAfter: time),
                subject: name,
                subjectPublicKeyInfo: IETF.RFC.`5280`.SubjectPublicKeyInfo(
                    algorithm: algorithm,
                    subjectPublicKey: try ISO.`8824`.`1`.BitString(bytes: [1])
                )
            )
        }

        // CEILING: The values that are left to find are counted in one dictionary.
        @Test
        func `Attribute.==(_:_:) counts its values in one dictionary`() throws {
            let value = try Self.attribute([2, 5, 4, 6], ISO.`8824`.`1`.UTF8String("a")).value
            let own = IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [value])
            let other = IETF.RFC.`5280`.Attribute(type: [2, 5, 4, 6], values: [value])
            Self.record("IETF.RFC.`5280`.Attribute.==(_:_:)", expected: 1) {
                Benchmark.consume(own == other)
            }
        }

        // CEILING: The attributes that are left to find are counted in one dictionary.
        @Test
        func `RelativeDistinguishedName.==(_:_:) counts its attributes in one dictionary`() throws {
            let attribute = try Self.attribute([2, 5, 4, 6], ISO.`8824`.`1`.UTF8String("a"))
            let own = IETF.RFC.`5280`.RelativeDistinguishedName([attribute])
            let other = IETF.RFC.`5280`.RelativeDistinguishedName([attribute])
            Self.record("IETF.RFC.`5280`.RelativeDistinguishedName.==(_:_:)", expected: 1) {
                Benchmark.consume(own == other)
            }
        }

        // CEILING: Each of the two strings is read from its encoding, into its code units and into text.
        @Test
        func `AttributeTypeAndValue.matches(_:) reads two strings of two octets a character`() throws {
            let own = try Self.attribute([2, 5, 4, 3], ISO.`8824`.`1`.BMPString("a"))
            let other = try Self.attribute([2, 5, 4, 3], ISO.`8824`.`1`.BMPString("A"))
            Self.record("IETF.RFC.`5280`.AttributeTypeAndValue.matches(_:)", expected: 6) {
                Benchmark.consume(own.matches(other))
            }
        }

        // CEILING: The key is handed to the hash function, and the identifier kept, as arrays.
        @Test
        func `SubjectKeyIdentifier.init(identifying:by:hashing:) keeps the end of the hash`() throws {
            let key = try Self.certificate().subjectPublicKeyInfo
            let hash = [UInt8](repeating: 1, count: 20)
            Self.record("IETF.RFC.`5280`.SubjectKeyIdentifier.init(identifying:by:hashing:)", expected: 1) {
                do {
                    Benchmark.consume(
                        try IETF.RFC.`5280`.SubjectKeyIdentifier(identifying: key, by: .truncatedSHA1) { _ in hash }
                    )
                } catch {}
            }
        }

        // CEILING: The names of the issuer and the subject are read from their encodings.
        @Test
        func `TBSCertificate.isRFC5280Conformant reads its fields`() throws {
            let certificate = try Self.certificate()
            Self.record("IETF.RFC.`5280`.TBSCertificate.isRFC5280Conformant", expected: 4) {
                Benchmark.consume(certificate.isRFC5280Conformant)
            }
        }

        // CEILING: The certificates seen and the policy graph are kept while the path is read.
        @Test
        func `Path.validate(from:at:within:policy:revocation:verifying:) keeps the state of the path`() throws {
            let tbs = try Self.certificate()
            let certificate = try IETF.RFC.`5280`.Certificate(
                tbsCertificate: tbs,
                signatureAlgorithm: tbs.signature,
                signatureValue: try ISO.`8824`.`1`.BitString(bytes: [1])
            )
            let path = IETF.RFC.`5280`.Path([certificate])
            let anchor = IETF.RFC.`5280`.TrustAnchor(subject: certificate)
            Self.record("IETF.RFC.`5280`.Path.validate(from:at:within:policy:revocation:verifying:)", expected: 4) {
                do throws(IETF.RFC.`5280`.Path.Error) {
                    Benchmark.consume(try path.validate(from: anchor, at: tbs.validity.notBefore) { _, _ in true })
                } catch {}
            }
        }
    }
#endif
