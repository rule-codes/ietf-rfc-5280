#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import IETF_RFC_4291
    import IETF_RFC_5280
    import IETF_RFC_791
    import ISO_8824_1
    import Testing

    extension Allocations {
        static let ipv4Constraint = ISO.`8824`.`1`.OctetString(contentBytes: [10, 0, 0, 0, 255, 0, 0, 0])

        static let ipv6Constraint = ISO.`8824`.`1`.OctetString(contentBytes: ArraySlice(repeating: 0xFF, count: 32))

        static let ipv4Address: ArraySlice<UInt8> = [10, 0, 0, 1]

        static let ipv6Address = ArraySlice<UInt8>(repeating: 0xFF, count: 16)

        static let ipv4Range = IETF.RFC.`5280`.NameConstraints.IPAddress.v4(base: .loopback, mask: .broadcast)

        static let ipv6Range = IETF.RFC.`5280`.NameConstraints.IPAddress.v6(base: .loopback, mask: .loopback)

        @Test
        func `NameConstraints.IPAddress.init(constraint:) reads the octets in place`() {
            Self.record("IETF.RFC.`5280`.NameConstraints.IPAddress.init(constraint:)", expected: 0) {
                do {
                    Benchmark.consume(try IETF.RFC.`5280`.NameConstraints.IPAddress(constraint: Self.ipv4Constraint))
                    Benchmark.consume(try IETF.RFC.`5280`.NameConstraints.IPAddress(constraint: Self.ipv6Constraint))
                } catch {}
            }
        }

        @Test
        func `NameConstraints.IPAddress.contains(_:) reads the octets in place`() {
            Self.record("IETF.RFC.`5280`.NameConstraints.IPAddress.contains(_: ArraySlice<UInt8>)", expected: 0) {
                Benchmark.consume(Self.ipv4Range.contains(Self.ipv4Address))
                Benchmark.consume(Self.ipv6Range.contains(Self.ipv6Address))
            }
        }
    }
#endif
