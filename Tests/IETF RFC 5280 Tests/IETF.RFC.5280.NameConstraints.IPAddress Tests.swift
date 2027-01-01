import IETF_RFC_4291
import IETF_RFC_791
import IETF_RFC_791_Standard_Library_Integration
import ISO_8824_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.NameConstraints.IPAddress Tests` {}

extension `IETF.RFC.5280.NameConstraints.IPAddress Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.NameConstraints.IPAddress Tests`.Test.Unit {

    @Test
    func `Splits an IPv4 constraint into base and mask halves`() throws {
        let range = try IETF.RFC.`5280`.NameConstraints.IPAddress(
            constraint: ISO.`8824`.`1`.OctetString(contentBytes: [10, 0, 0, 0, 255, 0, 0, 0])
        )
        #expect(range == .v4(base: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 0), mask: IETF.RFC.`791`.IPv4.Address(255, 0, 0, 0)))
        #expect(range.isIPv4)
        #expect(range.prefixLength == 8)
    }

    @Test(.tags(.`section 4.2.1.10`))
    func `Contains masks the address before comparing`() throws {
        let range = try IETF.RFC.`5280`.NameConstraints.IPAddress(
            constraint: ISO.`8824`.`1`.OctetString(contentBytes: [192, 0, 2, 0, 255, 255, 255, 0])
        )
        #expect(range.contains(IETF.RFC.`791`.IPv4.Address(192, 0, 2, 1)))
        #expect(range.contains([192, 0, 2, 255]))
        #expect(!range.contains(IETF.RFC.`791`.IPv4.Address(192, 0, 3, 1)))
    }

    @Test
    func `An IPv6 constraint takes 32 octets`() throws {
        var constraint = [UInt8](repeating: 0, count: 32)
        constraint[0] = 0x20
        constraint[1] = 0x01
        constraint[2] = 0x0d
        constraint[3] = 0xb8
        constraint.replaceSubrange(16..<20, with: repeatElement(0xFF, count: 4))
        let range = try IETF.RFC.`5280`.NameConstraints.IPAddress(
            constraint: ISO.`8824`.`1`.OctetString(contentBytes: constraint[...])
        )
        #expect(!range.isIPv4)
        #expect(range.prefixLength == 32)
        var address = [UInt8](repeating: 0, count: 16)
        address[0] = 0x20
        address[1] = 0x01
        address[2] = 0x0d
        address[3] = 0xb8
        address[15] = 1
        #expect(range.contains(address[...]))
        address[0] = 0x30
        #expect(!range.contains(address[...]))
    }
}

extension `IETF.RFC.5280.NameConstraints.IPAddress Tests`.Test.`Edge Case` {

    @Test
    func `Rejects constraint lengths other than 8 and 32`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.NameConstraints.IPAddress(
                constraint: ISO.`8824`.`1`.OctetString(contentBytes: [10, 0, 0, 0])
            )
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.NameConstraints.IPAddress(
                constraint: ISO.`8824`.`1`.OctetString(contentBytes: [10, 0, 0, 0, 255, 0, 0, 0, 0])
            )
        }
    }

    @Test
    func `An address of the wrong family never matches`() throws {
        let range = try IETF.RFC.`5280`.NameConstraints.IPAddress(
            constraint: ISO.`8824`.`1`.OctetString(contentBytes: [10, 0, 0, 0, 255, 0, 0, 0])
        )
        #expect(!range.contains(ArraySlice([UInt8](repeating: 0, count: 16))))
        #expect(!range.contains(IETF.RFC.`4291`.IPv6.Address.loopback))
        #expect(!range.contains([]))
    }

    @Test
    func `Non-contiguous masks are preserved but reported non-conformant`() {
        let range = IETF.RFC.`5280`.NameConstraints.IPAddress.v4(
            base: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 0),
            mask: IETF.RFC.`791`.IPv4.Address(255, 0, 255, 0)
        )
        #expect(!range.isCIDRConformant)
        #expect(range.prefixLength == nil)
        #expect(range.contains(IETF.RFC.`791`.IPv4.Address(10, 99, 0, 42)))
        #expect(!range.contains(IETF.RFC.`791`.IPv4.Address(10, 99, 1, 42)))
    }

    @Test
    func `Partial-byte contiguous masks are conformant`() {
        let range = IETF.RFC.`5280`.NameConstraints.IPAddress.v4(
            base: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 0),
            mask: IETF.RFC.`791`.IPv4.Address(255, 224, 0, 0)
        )
        #expect(range.isCIDRConformant)
        #expect(range.prefixLength == 11)
        let nonContiguous = IETF.RFC.`5280`.NameConstraints.IPAddress.v4(
            base: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 0),
            mask: IETF.RFC.`791`.IPv4.Address(255, 160, 0, 0)
        )
        #expect(!nonContiguous.isCIDRConformant)
    }

    @Test
    func `The all-zeros and all-ones masks are conformant`() {
        #expect(
            IETF.RFC.`5280`.NameConstraints.IPAddress.v4(
                base: IETF.RFC.`791`.IPv4.Address(0, 0, 0, 0),
                mask: IETF.RFC.`791`.IPv4.Address(0, 0, 0, 0)
            ).prefixLength == 0
        )
        #expect(
            IETF.RFC.`5280`.NameConstraints.IPAddress.v4(
                base: IETF.RFC.`791`.IPv4.Address(10, 0, 0, 1),
                mask: IETF.RFC.`791`.IPv4.Address(255, 255, 255, 255)
            ).prefixLength == 32
        )
    }

    @Test
    func `IPv6 contiguity is judged across all segments`() throws {
        var octets = [UInt8](repeating: 0, count: 32)
        octets[16] = 0xFF
        octets[24] = 0xFF
        let range = try IETF.RFC.`5280`.NameConstraints.IPAddress(
            constraint: ISO.`8824`.`1`.OctetString(contentBytes: octets[...])
        )
        #expect(!range.isCIDRConformant)
        #expect(range.prefixLength == nil)
    }

    @Test
    func `An IPv6 mask that ends in the low half is contiguous`() throws {
        var octets = [UInt8](repeating: 0, count: 32)
        octets[8] = 0x01
        octets.replaceSubrange(16..<25, with: repeatElement(0xFF, count: 9))
        let range = try IETF.RFC.`5280`.NameConstraints.IPAddress(
            constraint: ISO.`8824`.`1`.OctetString(contentBytes: octets[...])
        )
        #expect(range.isCIDRConformant)
        #expect(range.prefixLength == 72)
        var address = [UInt8](repeating: 0, count: 16)
        address[8] = 0x01
        address[9] = 0xFF
        #expect(range.contains(address[...]))
        #expect(!range.contains(address[1...]))
        #expect(!range.contains(address[..<4]))
        address[8] = 0x02
        #expect(!range.contains(address[...]))
    }

    @Test
    func `An IPv4 range rejects octets of another length`() throws {
        let range = try IETF.RFC.`5280`.NameConstraints.IPAddress(
            constraint: ISO.`8824`.`1`.OctetString(contentBytes: [10, 0, 0, 0, 255, 0, 0, 0])
        )
        #expect(!range.contains([10, 0, 0]))
        #expect(!range.contains([10, 0, 0, 1, 0]))
    }
}

extension `IETF.RFC.5280.NameConstraints.IPAddress Tests`.Test.`Edge Case` {
    @Test
    func `A range holds no address of the other version`() throws {
        let four = try IETF.RFC.`5280`.NameConstraints.IPAddress(constraint: ISO.`8824`.`1`.OctetString(contentBytes: [0, 0, 0, 0, 0, 0, 0, 0]))
        let six = try IETF.RFC.`5280`.NameConstraints.IPAddress(constraint: ISO.`8824`.`1`.OctetString(contentBytes: ArraySlice(repeating: 0, count: 32)))
        #expect(four.contains(.loopback as IETF.RFC.`791`.IPv4.Address))
        #expect(!four.contains(.loopback as IETF.RFC.`4291`.IPv6.Address))
        #expect(six.contains(.loopback as IETF.RFC.`4291`.IPv6.Address))
        #expect(!six.contains(.loopback as IETF.RFC.`791`.IPv4.Address))
    }

    @Test
    func `The octets of a range are read in network order`() throws {
        let four = try IETF.RFC.`5280`.NameConstraints.IPAddress(constraint: ISO.`8824`.`1`.OctetString(contentBytes: [1, 2, 3, 4, 255, 255, 255, 255]))
        #expect(four == .v4(base: IETF.RFC.`791`.IPv4.Address(rawValue: 0x0102_0304), mask: .broadcast))
        let octets = (1...16).map { UInt8($0) } + [UInt8](repeating: 0xFF, count: 16)
        let ones = UInt16.max
        #expect(
            try IETF.RFC.`5280`.NameConstraints.IPAddress(constraint: ISO.`8824`.`1`.OctetString(contentBytes: octets[...]))
                == .v6(
                    base: IETF.RFC.`4291`.IPv6.Address(0x0102, 0x0304, 0x0506, 0x0708, 0x090A, 0x0B0C, 0x0D0E, 0x0F10),
                    mask: IETF.RFC.`4291`.IPv6.Address(ones, ones, ones, ones, ones, ones, ones, ones)
                )
        )
    }
}
