import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.Certificate.Version Tests` {}

extension `IETF.RFC.5280.Certificate.Version Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
    }
}

extension `IETF.RFC.5280.Certificate.Version Tests`.Test.Unit {

    @Test
    func `A version is read from an integer`() throws {
        #expect(try IETF.RFC.`5280`.Certificate.Version(derEncoded: [0x02, 0x01, 0x02]) == .v3)
    }

    @Test
    func `The named versions carry their wire values`() {
        #expect(IETF.RFC.`5280`.Certificate.Version.v1.rawValue == 0)
        #expect(IETF.RFC.`5280`.Certificate.Version.v2.rawValue == 1)
        #expect(IETF.RFC.`5280`.Certificate.Version.v3.rawValue == 2)
    }

    @Test
    func `Versions order by wire value`() {
        #expect(IETF.RFC.`5280`.Certificate.Version.v1 < .v2)
        #expect(IETF.RFC.`5280`.Certificate.Version.v2 < .v3)
        #expect(!(IETF.RFC.`5280`.Certificate.Version.v3 < .v3))
    }

    @Test
    func `Unknown raw values are representable and described by value`() {
        let future = IETF.RFC.`5280`.Certificate.Version(rawValue: 3)
        #expect(future > .v3)
        #expect(future.description == "Version(rawValue: 3)")
        #expect(IETF.RFC.`5280`.Certificate.Version.v3.description == "v3")
        #expect(IETF.RFC.`5280`.Certificate.Version.v1.description == "v1")
    }
}
