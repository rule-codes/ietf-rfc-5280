import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.NameConstraints.URI Tests` {}

extension `IETF.RFC.5280.NameConstraints.URI Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.NameConstraints.URI Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.1.10`))
    func `The section 4-2-1-10 domain examples hold`() {
        #expect(IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "host.example.com", constraint: ".example.com"))
        #expect(IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "my.host.example.com", constraint: ".example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "example.com", constraint: ".example.com"))
    }

    @Test
    func `A host constraint matches exactly one host`() {
        #expect(IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "host.example.com", constraint: "host.example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "my.host.example.com", constraint: "host.example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "example.com", constraint: "host.example.com"))
    }

    @Test
    func `Comparison ignores ASCII case`() {
        #expect(IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "Host.Example.COM", constraint: "host.example.com"))
        #expect(IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "a.example.com", constraint: ".EXAMPLE.com"))
    }
}

extension `IETF.RFC.5280.NameConstraints.URI Tests`.Test.`Edge Case` {

    @Test
    func `Empty hosts and empty constraints never match`() {
        #expect(!IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "", constraint: "host.example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "host.example.com", constraint: ""))
        #expect(!IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "", constraint: ""))
    }

    @Test
    func `A domain constraint does not match a partial label`() {
        #expect(!IETF.RFC.`5280`.NameConstraints.URI.satisfies(host: "badexample.com", constraint: ".example.com"))
    }
}
