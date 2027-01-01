import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.AlgorithmIdentifier Tests` {}

extension `IETF.RFC.5280.AlgorithmIdentifier Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.AlgorithmIdentifier Tests`.Test.Unit {

    @Test(.tags(.`section 4.1.1.2`, .`section 4.1.2.3`))
    func `Parses sha256WithRSAEncryption with NULL parameters`() throws {
        let fixture: [UInt8] = [
            0x30, 0x0d,
            0x06, 0x09, 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x01, 0x0b,
            0x05, 0x00,
        ]
        let identifier = try IETF.RFC.`5280`.AlgorithmIdentifier(derEncoded: fixture)
        #expect(identifier.algorithm == [1, 2, 840, 113549, 1, 1, 11])
        #expect(identifier.parameters != nil)
        #expect(try derBytes(of: identifier) == fixture)
    }

    @Test(.tags(.`section 4.1.1.2`, .`section 4.1.2.3`))
    func `Parses ecdsa-with-SHA256 with absent parameters`() throws {
        let fixture: [UInt8] = [
            0x30, 0x0a,
            0x06, 0x08, 0x2a, 0x86, 0x48, 0xce, 0x3d, 0x04, 0x03, 0x02,
        ]
        let identifier = try IETF.RFC.`5280`.AlgorithmIdentifier(derEncoded: fixture)
        #expect(identifier.algorithm == [1, 2, 840, 10045, 4, 3, 2])
        #expect(identifier.parameters == nil)
        #expect(try derBytes(of: identifier) == fixture)
    }
}

extension `IETF.RFC.5280.AlgorithmIdentifier Tests`.Test.`Edge Case` {

    @Test
    func `NULL and absent parameters are distinct values`() throws {
        let algorithm: ISO.`8824`.`1`.ObjectIdentifier = [1, 2, 840, 113549, 1, 1, 11]
        let withNull = IETF.RFC.`5280`.AlgorithmIdentifier(
            algorithm: algorithm,
            parameters: try ISO.`8825`.`1`.`Any`(erasing: ISO.`8824`.`1`.Null())
        )
        let absent = IETF.RFC.`5280`.AlgorithmIdentifier(algorithm: algorithm)
        #expect(withNull != absent)
        #expect(try derBytes(of: withNull) != derBytes(of: absent))
        #expect(try roundTrips(withNull))
        #expect(try roundTrips(absent))
    }
}
