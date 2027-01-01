import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Certificate.SerialNumber Tests` {}

extension `IETF.RFC.5280.Certificate.SerialNumber Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.Certificate.SerialNumber Tests`.Test.Unit {

    @Test
    func `The description is each octet as two hexadecimal digits`() {
        #expect(IETF.RFC.`5280`.Certificate.SerialNumber(bytes: [0x00, 0x8f, 0x0a]).description == "00:8f:0a")
    }

    @Test
    func `Encodes an unsigned value in minimal big-endian form`() throws {
        let serial = IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(256))
        #expect(Array(serial.bytes) == [0x01, 0x00])
        #expect(try derBytes(of: serial) == [0x02, 0x02, 0x01, 0x00])
        #expect(serial.isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.1.2.2`))
    func `Pads a high-bit leading octet to stay positive`() {
        let serial = IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(0x80))
        #expect(Array(serial.bytes) == [0x00, 0x80])
        #expect(serial.isRFC5280Conformant)
    }

    @Test
    func `Round-trips through DER`() throws {
        let serial = IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(0x0123_4567_89ab_cdef))
        #expect(try roundTrips(serial))
    }
}

extension `IETF.RFC.5280.Certificate.SerialNumber Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.1.2.2`))
    func `Negative values are nonconformant but preserved`() throws {
        let fixture: [UInt8] = [0x02, 0x01, 0xff]
        let serial = try IETF.RFC.`5280`.Certificate.SerialNumber(derEncoded: fixture)
        #expect(!serial.isRFC5280Conformant)
        #expect(try derBytes(of: serial) == fixture)
    }

    @Test(.tags(.`section 4.1.2.2`))
    func `Zero is nonconformant`() {
        let serial = IETF.RFC.`5280`.Certificate.SerialNumber(UInt64(0))
        #expect(Array(serial.bytes) == [0x00])
        #expect(!serial.isRFC5280Conformant)
    }

    @Test(.tags(.`section 4.1.2.2`))
    func `Values longer than 20 octets are nonconformant but preserved`() throws {
        let content = [UInt8](repeating: 0x7f, count: 21)
        let serial = IETF.RFC.`5280`.Certificate.SerialNumber(bytes: content[...])
        #expect(!serial.isRFC5280Conformant)

        let twenty = IETF.RFC.`5280`.Certificate.SerialNumber(bytes: [UInt8](repeating: 0x7f, count: 20)[...])
        #expect(twenty.isRFC5280Conformant)
    }
}

extension `IETF.RFC.5280.Certificate.SerialNumber Tests`.Test.`Edge Case` {
    @Test
    func `A serial number is a minimal INTEGER`() {
        for bytes: [UInt8] in [[0x02, 0x00], [0x02, 0x02, 0x00, 0x01], [0x02, 0x02, 0xff, 0x80]] {
            #expect(throws: ISO.`8824`.`1`.Error.self, "\(bytes)") {
                _ = try IETF.RFC.`5280`.Certificate.SerialNumber(derEncoded: bytes)
            }
        }
    }
}

extension `IETF.RFC.5280.Certificate.SerialNumber Tests`.Test.`Edge Case` {
    @Test(.tags(.`section 4.1.2.2`))
    func `A serial number has 1 to 20 octets and is positive`() {
        typealias SerialNumber = IETF.RFC.`5280`.Certificate.SerialNumber
        #expect(!SerialNumber(bytes: []).isRFC5280Conformant)
        #expect(!SerialNumber(bytes: [0x80]).isRFC5280Conformant)
        #expect(!SerialNumber(bytes: [0x00]).isRFC5280Conformant)
        #expect(SerialNumber(bytes: ArraySlice(repeating: 0x7F, count: 20)).isRFC5280Conformant)
        #expect(!SerialNumber(bytes: ArraySlice(repeating: 0x7F, count: 21)).isRFC5280Conformant)
    }
}
