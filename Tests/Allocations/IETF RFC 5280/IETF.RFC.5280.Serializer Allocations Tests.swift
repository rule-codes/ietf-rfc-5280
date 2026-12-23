#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5280
    import ISO_8824_1
    import ISO_8825_1
    import Testing

    extension Allocations {
        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `BasicConstraints.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.BasicConstraints.serialize(into:withIdentifier:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.basicConstraintsValue.serialize(into: &serializer, withIdentifier: .sequence) } catch {}
                Benchmark.consume(serializer)
            }
        }

        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `CertificateIssuer.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.CertificateIssuer.serialize(into:withIdentifier:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.certificateIssuerValue.serialize(into: &serializer, withIdentifier: .sequence) } catch {}
                Benchmark.consume(serializer)
            }
        }

        static let distributionPointNameValue = IETF.RFC.`5280`.DistributionPoint.Name.fullName(Self.names)

        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `DistributionPoint.Name.serialize(into:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.DistributionPoint.Name.serialize(into:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.distributionPointNameValue.serialize(into: &serializer) } catch {}
                Benchmark.consume(serializer)
            }
        }

        static let ediPartyNameValue = IETF.RFC.`5280`.EDIPartyName(partyName: .utf8String("a"))

        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `EDIPartyName.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.EDIPartyName.serialize(into:withIdentifier:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.ediPartyNameValue.serialize(into: &serializer, withIdentifier: .sequence) } catch {}
                Benchmark.consume(serializer)
            }
        }

        static let generalSubtreeValue = IETF.RFC.`5280`.GeneralSubtree(base: IETF.RFC.`5280`.GeneralName.rfc822Name("a"))

        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `GeneralSubtree.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.GeneralSubtree.serialize(into:withIdentifier:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.generalSubtreeValue.serialize(into: &serializer, withIdentifier: .sequence) } catch {}
                Benchmark.consume(serializer)
            }
        }

        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `IssuerAlternativeName.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.IssuerAlternativeName.serialize(into:withIdentifier:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.issuerAlternativeNameValue.serialize(into: &serializer, withIdentifier: .sequence) } catch {}
                Benchmark.consume(serializer)
            }
        }

        static let noticeReferenceValue = IETF.RFC.`5280`.NoticeReference(organization: .utf8String("a"), noticeNumbers: [])

        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `NoticeReference.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.NoticeReference.serialize(into:withIdentifier:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.noticeReferenceValue.serialize(into: &serializer, withIdentifier: .sequence) } catch {}
                Benchmark.consume(serializer)
            }
        }

        // CEILING: The serializer keeps the bytes it was given in one array.
        @Test
        func `SubjectAlternativeName.serialize(into:withIdentifier:) fills the serializer`() {
            Self.record("IETF.RFC.`5280`.SubjectAlternativeName.serialize(into:withIdentifier:)", expected: 1) {
                var serializer = ISO.`8825`.`1`.DER.Serializer()
                do { try Self.subjectAlternativeNameValue.serialize(into: &serializer, withIdentifier: .sequence) } catch {}
                Benchmark.consume(serializer)
            }
        }
    }
#endif
