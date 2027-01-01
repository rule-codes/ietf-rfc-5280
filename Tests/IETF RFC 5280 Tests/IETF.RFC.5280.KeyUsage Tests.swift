import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.KeyUsage Tests` {}

extension `IETF.RFC.5280.KeyUsage Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.KeyUsage Tests`.Test.Unit {

    @Test
    func `digitalSignature alone encodes as one octet with 7 padding bits`() throws {
        var usage = IETF.RFC.`5280`.KeyUsage()
        usage.digitalSignature = true
        #expect(try derBytes(of: usage) == [0x03, 0x02, 0x07, 0x80])
        #expect(try IETF.RFC.`5280`.KeyUsage(derEncoded: [0x03, 0x02, 0x07, 0x80]) == usage)
    }

    @Test
    func `keyCertSign and cRLSign encode with 1 padding bit`() throws {
        var usage = IETF.RFC.`5280`.KeyUsage()
        usage.keyCertSign = true
        usage.cRLSign = true
        #expect(try derBytes(of: usage) == [0x03, 0x02, 0x01, 0x06])
        let reparsed = try IETF.RFC.`5280`.KeyUsage(derEncoded: [0x03, 0x02, 0x01, 0x06])
        #expect(reparsed.keyCertSign)
        #expect(reparsed.cRLSign)
        #expect(!reparsed.digitalSignature)
    }

    @Test(.tags(.`section 4.2.1.3`))
    func `decipherOnly encodes as two octets with 7 padding bits`() throws {
        var usage = IETF.RFC.`5280`.KeyUsage()
        usage.decipherOnly = true
        #expect(usage.decipherOnly)
        #expect(try derBytes(of: usage) == [0x03, 0x03, 0x07, 0x00, 0x80])
        #expect(try IETF.RFC.`5280`.KeyUsage(derEncoded: [0x03, 0x03, 0x07, 0x00, 0x80]) == usage)
    }

    @Test(.tags(.`section 4.2.1.3`))
    func `Each named bit round-trips independently`() throws {
        try (0..<9).forEach { bit throws in
            let usage = IETF.RFC.`5280`.KeyUsage(rawValue: 0x8000 >> bit)
            #expect(try roundTrips(usage), "named bit \(bit)")
        }
    }

    @Test(.tags(.`section 4.2.1.3`))
    func `Accessors map to their named bits`() {
        var usage = IETF.RFC.`5280`.KeyUsage()
        usage.nonRepudiation = true
        #expect(usage.rawValue == 0x4000)
        #expect(usage.nonRepudiation)
        usage.keyEncipherment = true
        #expect(usage.rawValue == 0x6000)
        usage.nonRepudiation = false
        #expect(usage.rawValue == 0x2000)
        #expect(usage.keyEncipherment)
        usage.dataEncipherment = true
        usage.keyAgreement = true
        usage.encipherOnly = true
        #expect(usage.dataEncipherment && usage.keyAgreement && usage.encipherOnly)
    }
}

extension `IETF.RFC.5280.KeyUsage Tests`.Test.`Edge Case` {

    @Test
    func `An all-zero value encodes as an empty BIT STRING`() throws {
        let usage = IETF.RFC.`5280`.KeyUsage()
        #expect(try derBytes(of: usage) == [0x03, 0x01, 0x00])
        #expect(try IETF.RFC.`5280`.KeyUsage(derEncoded: [0x03, 0x01, 0x00]) == usage)
    }

    @Test
    func `Rejects more than two content octets`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.KeyUsage(derEncoded: [0x03, 0x04, 0x00, 0x80, 0x00, 0x80])
        }
    }

    @Test
    func `Bits beyond decipherOnly are refused on serialize as on parse`() {
        for bit in (9...15) {
            #expect(throws: ISO.`8824`.`1`.Error.self, "bit \(bit)") {
                _ = try derBytes(of: IETF.RFC.`5280`.KeyUsage(rawValue: 0x8000 >> UInt16(bit)))
            }
        }
    }

    @Test(.tags(.`section 4.2.1.3`))
    func `The extension bridge defaults to critical`() throws {
        var usage = IETF.RFC.`5280`.KeyUsage()
        usage.digitalSignature = true
        let certificateExtension = try usage.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.keyUsage)
        #expect(try IETF.RFC.`5280`.KeyUsage(certificateExtension) == usage)
    }
}

extension `IETF.RFC.5280.KeyUsage Tests`.Test.`Edge Case` {
    @Test
    func `Named bit lists have no trailing zero bits`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.KeyUsage(derEncoded: [0x03, 0x02, 0x06, 0x80])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.ReasonFlags(derEncoded: [0x03, 0x03, 0x00, 0x40, 0x00])
        }
    }
}
