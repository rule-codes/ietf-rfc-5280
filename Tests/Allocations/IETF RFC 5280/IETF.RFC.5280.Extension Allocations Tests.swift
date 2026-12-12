#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Cardinal
    import IETF_RFC_5280
    import Testing

    extension Allocations {
        static let points: [IETF.RFC.`5280`.DistributionPoint] = [IETF.RFC.`5280`.DistributionPoint()]

        static let number = IETF.RFC.`5280`.CRLNumber(bytes: [1])

        static let skip: Cardinal = 1

        static let authorityKeyIdentifierValue = IETF.RFC.`5280`.AuthorityKeyIdentifier()

        @Test
        func `AuthorityKeyIdentifier.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.AuthorityKeyIdentifier.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.authorityKeyIdentifierValue.makeExtension())
            }
        }

        static let basicConstraintsValue = IETF.RFC.`5280`.BasicConstraints(isCA: true)

        @Test
        func `BasicConstraints.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.BasicConstraints.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.basicConstraintsValue.makeExtension())
            }
        }

        static let cRLDistributionPointsValue = IETF.RFC.`5280`.CRLDistributionPoints(Self.points)

        @Test
        func `CRLDistributionPoints.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.CRLDistributionPoints.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.cRLDistributionPointsValue.makeExtension())
            }
        }

        static let cRLNumberValue = Self.number

        @Test
        func `CRLNumber.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.CRLNumber.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.cRLNumberValue.makeExtension())
            }
        }

        static let cRLReasonValue = IETF.RFC.`5280`.CRLReason.unspecified

        @Test
        func `CRLReason.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.CRLReason.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.cRLReasonValue.makeExtension())
            }
        }

        static let deltaCRLIndicatorValue = IETF.RFC.`5280`.DeltaCRLIndicator(baseCRLNumber: Self.number)

        @Test
        func `DeltaCRLIndicator.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.DeltaCRLIndicator.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.deltaCRLIndicatorValue.makeExtension())
            }
        }

        static let freshestCRLValue = IETF.RFC.`5280`.FreshestCRL(Self.points)

        @Test
        func `FreshestCRL.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.FreshestCRL.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.freshestCRLValue.makeExtension())
            }
        }

        static let inhibitAnyPolicyValue = IETF.RFC.`5280`.InhibitAnyPolicy(skipCerts: Self.skip)

        @Test
        func `InhibitAnyPolicy.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.InhibitAnyPolicy.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.inhibitAnyPolicyValue.makeExtension())
            }
        }

        static let issuingDistributionPointValue = IETF.RFC.`5280`.IssuingDistributionPoint()

        @Test
        func `IssuingDistributionPoint.makeExtension(criticality:) makes its encoded value`() {
            Self.record("IETF.RFC.`5280`.IssuingDistributionPoint.makeExtension(criticality:)", expected: 1) {
                Benchmark.consume(try? Self.issuingDistributionPointValue.makeExtension())
            }
        }
    }
#endif
