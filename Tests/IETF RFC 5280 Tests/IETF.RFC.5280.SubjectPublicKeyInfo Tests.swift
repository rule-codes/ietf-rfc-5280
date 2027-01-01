import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.SubjectPublicKeyInfo Tests` {}

extension `IETF.RFC.5280.SubjectPublicKeyInfo Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
    }
}

extension `IETF.RFC.5280.SubjectPublicKeyInfo Tests`.Test.Unit {

    @Test(.tags(.`section 4.1.2.7`))
    func `Round-trips an EC subject public key info`() throws {
        let spki = IETF.RFC.`5280`.SubjectPublicKeyInfo(
            algorithm: IETF.RFC.`5280`.AlgorithmIdentifier(
                algorithm: [1, 2, 840, 10045, 2, 1],
                parameters: try ISO.`8825`.`1`.`Any`(erasing: [1, 2, 840, 10045, 3, 1, 7] as ISO.`8824`.`1`.ObjectIdentifier)
            ),
            subjectPublicKey: try ISO.`8824`.`1`.BitString(bytes: [0x04, 0x01, 0x02, 0x03], paddingBits: 0)
        )
        #expect(try roundTrips(spki))
    }
}
