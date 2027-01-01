import Testing

@testable import IETF_RFC_5280

enum `IETF.RFC.5280.NameConstraints.DNSName Tests` {}

extension `IETF.RFC.5280.NameConstraints.DNSName Tests` {
    @Suite
    struct Test {
        @Suite struct Unit {}
        @Suite struct `Edge Case` {}
    }
}

extension `IETF.RFC.5280.NameConstraints.DNSName Tests`.Test.Unit {

    @Test(.tags(.`section 4.2.1.10`))
    func `The section 4-2-1-10 examples hold`() {
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("host.example.com", constraint: "host.example.com"))
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("www.host.example.com", constraint: "host.example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("host1.example.com", constraint: "host.example.com"))
    }

    @Test(.tags(.`section 7.2`))
    func `Matching is a whole-label suffix test`() {
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("example.com", constraint: "example.com"))
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("a.b.example.com", constraint: "example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("badexample.com", constraint: "example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("example.com", constraint: "www.example.com"))
    }

    @Test(.tags(.`section 7.2`))
    func `Comparison ignores ASCII case`() {
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("WWW.Example.COM", constraint: "example.com"))
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("www.example.com", constraint: "EXAMPLE.COM"))
    }
}

extension `IETF.RFC.5280.NameConstraints.DNSName Tests`.Test.`Edge Case` {

    @Test
    func `An empty constraint is satisfied by every name`() {
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("example.com", constraint: ""))
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("", constraint: ""))
    }

    @Test
    func `A name shorter than the constraint never satisfies it`() {
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("com", constraint: "example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("", constraint: "example.com"))
    }

    @Test(.tags(.`section 7.2`))
    func `A-labels participate as ordinary labels`() {
        #expect(IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("xn--bcher-kva.example", constraint: "xn--bcher-kva.example"))
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("xn--bcher-kva.example", constraint: "xn--bcher-kvab.example"))
    }

    @Test
    func `A name outside the preferred syntax satisfies nothing`() {
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("bad_host.example.com", constraint: "example.com"))
        #expect(!IETF.RFC.`5280`.NameConstraints.DNSName.satisfies("example.com", constraint: "bad_host.example.com"))
    }
}
