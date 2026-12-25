#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5280
    import ISO_8824_1
    import ISO_8825_1
    import Testing
    import Time

    extension Allocations {
        // CEILING: Each of the two names is read into a domain, which keeps its labels in one array.
        @Test
        func `DNSName.satisfies(_:constraint:) reads two domains`() {
            Self.record("IETF.RFC.`5280`.NameConstraints.DNSName.satisfies(_: some StringProtocol, constraint: some StringProtocol)", expected: 2) {
                Benchmark.consume(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("a", constraint: "a"))
            }
        }

        // CEILING: The host and the constraint are each read into a domain, which keeps its labels in one array.
        @Test
        func `URI.satisfies(host:constraint:) reads two domains`() {
            Self.record("IETF.RFC.`5280`.NameConstraints.URI.satisfies(host:constraint:)", expected: 2) {
                Benchmark.consume(IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "a", constraint: "a"))
            }
        }

        // CEILING: A bit string keeps its octets in one array, and the serializer the bytes it was given in another.
        @Test
        func `ReasonFlags.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.ReasonFlags.serialize(into:withIdentifier:)", expected: 2) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try IETF.RFC.`5280`.ReasonFlags.all.serialize(into: &serializer, withIdentifier: .objectIdentifier) } catch {}
                Benchmark.consume(serializer)
            }
        }

        // CEILING: The serializer keeps the bytes it was given in one array, which grows as they are appended.
        @Test
        func `TBSCertList.RevokedCertificate.serialize(into:withIdentifier:) fills the serializer`() throws {
            let revoked = IETF.RFC.`5280`.TBSCertList.RevokedCertificate(
                userCertificate: IETF.RFC.`5280`.Certificate.SerialNumber(bytes: [1]),
                revocationDate: try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: 1))
            )
            Self.record("IETF.RFC.`5280`.TBSCertList.RevokedCertificate.serialize(into:withIdentifier:)", expected: 2) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try revoked.serialize(into: &serializer, withIdentifier: .objectIdentifier) } catch {}
                Benchmark.consume(serializer)
            }
        }

        // CEILING: The serializer keeps the bytes it was given in one array, which grows as they are appended.
        @Test
        func `Time.serialize(into:) fills the serializer`() throws {
            let time = try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: 1))
            Self.record("IETF.RFC.`5280`.Time.serialize(into:)", expected: 2) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try time.serialize(into: &serializer) } catch {}
                Benchmark.consume(serializer)
            }
        }

        // CEILING: The serializer keeps the bytes it was given in one array, which grows as they are appended.
        @Test
        func `Validity.serialize(into:withIdentifier:) fills the serializer`() throws {
            let time = try IETF.RFC.`5280`.Time(Time.Instant(secondsSinceUnixEpoch: 1))
            let validity = IETF.RFC.`5280`.Validity(notBefore: time, notAfter: time)
            Self.record("IETF.RFC.`5280`.Validity.serialize(into:withIdentifier:)", expected: 3) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try validity.serialize(into: &serializer, withIdentifier: .objectIdentifier) } catch {}
                Benchmark.consume(serializer)
            }
        }
    }
#endif
