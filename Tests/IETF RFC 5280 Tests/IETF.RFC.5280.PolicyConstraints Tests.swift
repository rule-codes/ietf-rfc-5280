import Cardinal
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.PolicyConstraints Tests` {}

extension `IETF.RFC.5280.PolicyConstraints Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.PolicyConstraints Tests`.Test.Unit {

    @Test
    func `requireExplicitPolicy serializes to the known DER bytes`() throws {
        let constraints = IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: 0)
        let fixture: [UInt8] = [0x30, 0x03, 0x80, 0x01, 0x00]
        #expect(try derBytes(of: constraints) == fixture)
        #expect(try IETF.RFC.`5280`.PolicyConstraints(derEncoded: fixture) == constraints)
    }

    @Test
    func `inhibitPolicyMapping uses context tag 1`() throws {
        let constraints = IETF.RFC.`5280`.PolicyConstraints(inhibitPolicyMapping: 1)
        let fixture: [UInt8] = [0x30, 0x03, 0x81, 0x01, 0x01]
        #expect(try derBytes(of: constraints) == fixture)
        #expect(try IETF.RFC.`5280`.PolicyConstraints(derEncoded: fixture) == constraints)
    }

    @Test(.tags(.`section 4.2.1.11`))
    func `Both fields together round-trip`() throws {
        #expect(try roundTrips(IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: 2, inhibitPolicyMapping: 3)))
    }

    @Test(.tags(.`section 4.2.1.11`))
    func `The extension bridge defaults to critical`() throws {
        let constraints = IETF.RFC.`5280`.PolicyConstraints(requireExplicitPolicy: 0)
        let certificateExtension = try constraints.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == [2, 5, 29, 36])
        #expect(try IETF.RFC.`5280`.PolicyConstraints(certificateExtension) == constraints)
    }
}

extension `IETF.RFC.5280.PolicyConstraints Tests`.Test.`Edge Case` {

    @Test(.tags(.`section 4.2.1.11`))
    func `An empty PolicyConstraints is rejected at the wire boundary`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.PolicyConstraints(derEncoded: [0x30, 0x00])
        }
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try derBytes(of: IETF.RFC.`5280`.PolicyConstraints())
        }
    }

    @Test
    func `A negative SkipCerts is rejected`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.PolicyConstraints(derEncoded: [0x30, 0x03, 0x80, 0x01, 0xFF])
        }
    }
}
