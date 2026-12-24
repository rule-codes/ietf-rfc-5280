#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_5280
    import Testing

    extension Allocations {
        @Test
        func `a serial number and a CRL number from an integer make the one array they keep`() {
            Self.record("IETF.RFC.`5280`.Certificate.SerialNumber.init(_:)", expected: 1) {
                Benchmark.consume(IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(1)))
            }
            Self.record("IETF.RFC.`5280`.CRLNumber.init(_: some FixedWidthInteger & UnsignedInteger)", expected: 1) {
                Benchmark.consume(IETF.RFC.`5280`.CRLNumber(UInt64(1)))
            }
        }
    }
#endif
