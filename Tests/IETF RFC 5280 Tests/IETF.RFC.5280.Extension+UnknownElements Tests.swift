import ISO_8824_1
import ISO_8825_1
import Testing

@testable import IETF_RFC_5280

@Suite
struct `IETF.RFC.5280.Extension+UnknownElements Tests` {

    private func certificateExtension(
        _ id: ISO.`8824`.`1`.ObjectIdentifier,
        critical: Bool,
        _ bytes: [UInt8]
    ) -> IETF.RFC.`5280`.Extension {
        IETF.RFC.`5280`.Extension(extnID: id, critical: critical, extnValue: ISO.`8824`.`1`.OctetString(contentBytes: bytes[...]))
    }

    @Test(.tags(.`section B`))
    func `An unknown bit is ignored in a non-critical extension and refused in a critical one`() throws {
        let bytes: [UInt8] = [0x03, 0x03, 0x06, 0x80, 0x40]
        let lenient = self.certificateExtension(IETF.RFC.`5280`.KeyUsage.extensionID, critical: false, bytes)
        let usage = try IETF.RFC.`5280`.KeyUsage(lenient)
        #expect(usage.rawValue == 0x8000)
        #expect(lenient.extnValue.bytes.elementsEqual(bytes))
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            try IETF.RFC.`5280`.KeyUsage(certificateExtension(IETF.RFC.`5280`.KeyUsage.extensionID, critical: true, bytes))
        }
    }

    @Test(.tags(.`section B`))
    func `A field at the end is ignored in a non-critical extension and refused in a critical one`() throws {
        let bytes: [UInt8] = [0x30, 0x05, 0x01, 0x01, 0xFF, 0x89, 0x00]
        let id = IETF.RFC.`5280`.BasicConstraints.extensionID
        let constraints = try IETF.RFC.`5280`.BasicConstraints(self.certificateExtension(id, critical: false, bytes))
        #expect(constraints.isCA)
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            try IETF.RFC.`5280`.BasicConstraints(certificateExtension(id, critical: true, bytes))
        }
    }

    @Test(.tags(.`section B`))
    func `A field at the end of a nested value is ignored or refused in the same way`() throws {
        let location: [UInt8] = [0x86, 0x08] + Array("http://a".utf8)
        let fullName: [UInt8] = [0xA0, 0x0A] + location
        let point: [UInt8] = [0x30, 0x10, 0xA0, 0x0C] + fullName + [0x89, 0x00]
        let bytes: [UInt8] = [0x30, 0x12] + point
        let id = IETF.RFC.`5280`.CRLDistributionPoints.extensionID
        let points = try IETF.RFC.`5280`.CRLDistributionPoints(self.certificateExtension(id, critical: false, bytes))
        #expect(points.distributionPoints.count == 1)
        #expect(throws: ISO.`8824`.`1`.Error.self) {
            try IETF.RFC.`5280`.CRLDistributionPoints(certificateExtension(id, critical: true, bytes))
        }
    }
}
