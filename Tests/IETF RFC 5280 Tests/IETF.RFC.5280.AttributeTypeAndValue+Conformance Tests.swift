import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.AttributeTypeAndValue+Conformance Tests` {
    @Test(.tags(.`section 4.1.2.4`, .`section 4.1.2.6`, .`section 7.3`))
    func `Naming attributes keep their length limits`() throws {
        let utf8 = { (count: Int) in ISO.`8824`.`1`.UTF8String(String(repeating: "é", count: count)) }
        #expect(try Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName, utf8(64)).isRFC5280Conformant)
        #expect(try !Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName, utf8(65)).isRFC5280Conformant)
        #expect(try !Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.commonName, utf8(0)).isRFC5280Conformant)
        #expect(try Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.pseudonym, utf8(128)).isRFC5280Conformant)
        #expect(try !Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.pseudonym, utf8(129)).isRFC5280Conformant)
        #expect(try Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.countryName, ISO.`8824`.`1`.PrintableString("NL")).isRFC5280Conformant)
        #expect(try !Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.countryName, ISO.`8824`.`1`.PrintableString("NLD")).isRFC5280Conformant)
        #expect(try !Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.countryName, utf8(2)).isRFC5280Conformant)
        let mail = { (count: Int) throws in try ISO.`8824`.`1`.IA5String(String(repeating: "a", count: count)) }
        #expect(try Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.emailAddress, mail(255)).isRFC5280Conformant)
        #expect(try !Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.emailAddress, mail(256)).isRFC5280Conformant)
        #expect(IETF.RFC.`5280`.AttributeTypeAndValue.characterLimit(for: ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.name) == 1...32768)
    }
}

extension `IETF.RFC.5280.AttributeTypeAndValue+Conformance Tests` {
    @Test
    func `A Teletex string counts by its octets and an attribute without a limit always conforms`() throws {
        func locality(_ count: Int) throws -> IETF.RFC.`5280`.AttributeTypeAndValue {
            let text = ISO.`8824`.`1`.TeletexString(contentBytes: ArraySlice(repeating: 0x41, count: count))
            return try Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.localityName, text)
        }
        #expect(try locality(128).isRFC5280Conformant)
        #expect(try !locality(129).isRFC5280Conformant)
        #expect(try !locality(0).isRFC5280Conformant)
        #expect(try Sample.attribute([1, 2, 3], ISO.`8824`.`1`.Null()).isRFC5280Conformant)
        #expect(try !Sample.attribute(ISO.`8824`.`1`.ObjectIdentifier.NameAttributes.localityName, ISO.`8824`.`1`.Null()).isRFC5280Conformant)
    }
}
