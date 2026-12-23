#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import IETF_RFC_5280
    import ISO_8824_1
    import Testing

    extension Allocations {
        static let points: [IETF.RFC.`5280`.DistributionPoint] = [
            IETF.RFC.`5280`.DistributionPoint(cRLIssuer: [IETF.RFC.`5280`.GeneralName.rfc822Name("")])
        ]

        static let number = IETF.RFC.`5280`.CRLNumber(bytes: [1])

        static let names: [IETF.RFC.`5280`.GeneralName] = [IETF.RFC.`5280`.GeneralName.rfc822Name("a")]

        static let skip: Cardinal = 1

        static let authorityKeyIdentifierValue = IETF.RFC.`5280`.AuthorityKeyIdentifier()

        @Test
        func `AuthorityKeyIdentifier.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.AuthorityKeyIdentifier.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.authorityKeyIdentifierValue.makeExtension()) } catch {}
            }
        }

        static let basicConstraintsValue = IETF.RFC.`5280`.BasicConstraints(isCA: true)

        @Test
        func `BasicConstraints.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.BasicConstraints.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.basicConstraintsValue.makeExtension()) } catch {}
            }
        }

        static let cRLDistributionPointsValue = IETF.RFC.`5280`.CRLDistributionPoints(Self.points)

        @Test
        func `CRLDistributionPoints.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.CRLDistributionPoints.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.cRLDistributionPointsValue.makeExtension()) } catch {}
            }
        }

        static let cRLNumberValue = Self.number

        @Test
        func `CRLNumber.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.CRLNumber.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.cRLNumberValue.makeExtension()) } catch {}
            }
        }

        static let cRLReasonValue = IETF.RFC.`5280`.CRLReason.unspecified

        @Test
        func `CRLReason.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.CRLReason.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.cRLReasonValue.makeExtension()) } catch {}
            }
        }

        static let deltaCRLIndicatorValue = IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: Self.number)

        @Test
        func `DeltaCRLIndicator.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.DeltaCRLIndicator.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.deltaCRLIndicatorValue.makeExtension()) } catch {}
            }
        }

        static let freshestCRLValue = IETF.RFC.`5280`.FreshestCRL(Self.points)

        @Test
        func `FreshestCRL.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.FreshestCRL.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.freshestCRLValue.makeExtension()) } catch {}
            }
        }

        static let inhibitAnyPolicyValue = IETF.RFC.`5280`.InhibitAnyPolicy(skipCerts: Self.skip)

        @Test
        func `InhibitAnyPolicy.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.InhibitAnyPolicy.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.inhibitAnyPolicyValue.makeExtension()) } catch {}
            }
        }

        static let issuingDistributionPointValue = IETF.RFC.`5280`.IssuingDistributionPoint()

        @Test
        func `IssuingDistributionPoint.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.IssuingDistributionPoint.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.issuingDistributionPointValue.makeExtension()) } catch {}
            }
        }

        static let certificateIssuerValue = IETF.RFC.`5280`.CertificateIssuer(Self.names)

        // CEILING: The extension keeps its encoded value in one array.
        @Test
        func `CertificateIssuer.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.CertificateIssuer.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.certificateIssuerValue.makeExtension()) } catch {}
            }
        }

        static let issuerAlternativeNameValue = IETF.RFC.`5280`.IssuerAlternativeName(Self.names)

        // CEILING: The extension keeps its encoded value in one array.
        @Test
        func `IssuerAlternativeName.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.IssuerAlternativeName.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.issuerAlternativeNameValue.makeExtension()) } catch {}
            }
        }

        static let subjectAlternativeNameValue = IETF.RFC.`5280`.SubjectAlternativeName(Self.names)

        // CEILING: The extension keeps its encoded value in one array.
        @Test
        func `SubjectAlternativeName.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.SubjectAlternativeName.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.subjectAlternativeNameValue.makeExtension()) } catch {}
            }
        }

        static let subjectKeyIdentifierValue = IETF.RFC.`5280`.SubjectKeyIdentifier(keyIdentifier: ISO.`8824`.`1`.OctetString(contentBytes: [1]))

        // CEILING: The extension keeps its encoded value in one array.
        @Test
        func `SubjectKeyIdentifier.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.SubjectKeyIdentifier.makeExtension(criticality:)", expected: 1) {
                do { Benchmark.consume(try Self.subjectKeyIdentifierValue.makeExtension()) } catch {}
            }
        }
    }
#endif
