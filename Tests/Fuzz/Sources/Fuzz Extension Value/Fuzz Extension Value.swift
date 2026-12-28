import Fuzz_Support
import IETF_RFC_5280

/// Reads the value of an extension in DER. The first byte chooses the extension, the rest is its value.
@c(LLVMFuzzerTestOneInput)
public func fuzz(_ data: UnsafePointer<UInt8>?, _ size: Int) -> CInt {
    var value = unsafe input(data, size)
    guard !value.isEmpty else { return 0 }
    switch value.removeFirst() % 25 {
    case 0: check(IETF.RFC.`5280`.AuthorityKeyIdentifier.self, value)
    case 1: check(IETF.RFC.`5280`.SubjectKeyIdentifier.self, value)
    case 2: check(IETF.RFC.`5280`.KeyUsage.self, value)
    case 3: check(IETF.RFC.`5280`.CertificatePolicies.self, value)
    case 4: check(IETF.RFC.`5280`.PolicyMappings.self, value)
    case 5: check(IETF.RFC.`5280`.SubjectAlternativeName.self, value)
    case 6: check(IETF.RFC.`5280`.IssuerAlternativeName.self, value)
    case 7: check(IETF.RFC.`5280`.SubjectDirectoryAttributes.self, value)
    case 8: check(IETF.RFC.`5280`.BasicConstraints.self, value)
    case 9: check(IETF.RFC.`5280`.NameConstraints.self, value)
    case 10: check(IETF.RFC.`5280`.PolicyConstraints.self, value)
    case 11: check(IETF.RFC.`5280`.ExtendedKeyUsage.self, value)
    case 12: check(IETF.RFC.`5280`.CRLDistributionPoints.self, value)
    case 13: check(IETF.RFC.`5280`.InhibitAnyPolicy.self, value)
    case 14: check(IETF.RFC.`5280`.FreshestCRL.self, value)
    case 15: check(IETF.RFC.`5280`.AuthorityInformationAccess.self, value)
    case 16: check(IETF.RFC.`5280`.SubjectInformationAccess.self, value)
    case 17: check(IETF.RFC.`5280`.PrivateKeyUsagePeriod.self, value)
    case 18: check(IETF.RFC.`5280`.CRLNumber.self, value)
    case 19: check(IETF.RFC.`5280`.DeltaCRLIndicator.self, value)
    case 20: check(IETF.RFC.`5280`.IssuingDistributionPoint.self, value)
    case 21: check(IETF.RFC.`5280`.CRLReason.self, value)
    case 22: check(IETF.RFC.`5280`.InvalidityDate.self, value)
    case 23: check(IETF.RFC.`5280`.CertificateIssuer.self, value)
    default: check(IETF.RFC.`5280`.HoldInstructionCode.self, value)
    }
    return 0
}
