import Cardinal
import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.BasicConstraints Tests` {}

extension `IETF.RFC.5280.BasicConstraints Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.BasicConstraints Tests`.Test.Unit {

    @Test
    func `An end-entity value encodes as an empty SEQUENCE`() throws {
        let constraints = IETF.RFC.`5280`.BasicConstraints(isCA: false)
        #expect(try derBytes(of: constraints) == [0x30, 0x00])
        #expect(try IETF.RFC.`5280`.BasicConstraints(derEncoded: [0x30, 0x00]) == constraints)
    }

    @Test
    func `A CA without path length encodes the boolean only`() throws {
        let constraints = IETF.RFC.`5280`.BasicConstraints(isCA: true)
        #expect(try derBytes(of: constraints) == [0x30, 0x03, 0x01, 0x01, 0xff])
        #expect(try IETF.RFC.`5280`.BasicConstraints(derEncoded: [0x30, 0x03, 0x01, 0x01, 0xff]) == constraints)
    }

    @Test(.tags(.`section 4.2.1.9`))
    func `A CA with pathLenConstraint zero encodes both fields`() throws {
        let constraints = IETF.RFC.`5280`.BasicConstraints(isCA: true, pathLenConstraint: 0)
        let fixture: [UInt8] = [0x30, 0x06, 0x01, 0x01, 0xff, 0x02, 0x01, 0x00]
        #expect(try derBytes(of: constraints) == fixture)
        #expect(try IETF.RFC.`5280`.BasicConstraints(derEncoded: fixture) == constraints)
    }
}

extension `IETF.RFC.5280.BasicConstraints Tests`.Test.`Edge Case` {

    @Test
    func `Rejects an explicitly encoded cA FALSE`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.BasicConstraints(derEncoded: [0x30, 0x03, 0x01, 0x01, 0x00])
        }
    }

    @Test(.tags(.`section 4.2.1.9`))
    func `Rejects a negative pathLenConstraint`() {
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            _ = try IETF.RFC.`5280`.BasicConstraints(derEncoded: [0x30, 0x06, 0x01, 0x01, 0xff, 0x02, 0x01, 0xff])
        }
    }

    @Test(.tags(.`section 4.2.1.9`))
    func `The extension bridge defaults to critical`() throws {
        let constraints = IETF.RFC.`5280`.BasicConstraints(isCA: true, pathLenConstraint: 3)
        let certificateExtension = try constraints.makeExtension()
        #expect(certificateExtension.critical)
        #expect(certificateExtension.extnID == IETF.RFC.`5280`.Extension.ID.basicConstraints)
        #expect(try IETF.RFC.`5280`.BasicConstraints(certificateExtension) == constraints)
    }
}
