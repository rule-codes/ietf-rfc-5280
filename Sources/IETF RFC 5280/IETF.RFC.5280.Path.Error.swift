public import Cardinal
public import ISO_8824_1

extension IETF.RFC.`5280`.Path {
    @frozen public enum Error: Swift.Error, Hashable {
        case empty
        case anchorNotYetValid
        case anchorExpired
        case repeatedCertificate(certificate: Cardinal)
        case signature(certificate: Cardinal)
        case notYetValid(certificate: Cardinal)
        case expired(certificate: Cardinal)
        case issuer(certificate: Cardinal)
        case revocationUndetermined(certificate: Cardinal)
        case revoked(certificate: Cardinal, reason: IETF.RFC.`5280`.CRLReason)
        case noRevAvail(certificate: Cardinal)
        case notCertificateAuthority(certificate: Cardinal)
        case pathLength(certificate: Cardinal)
        case keyCertSign(certificate: Cardinal)
        case policy(certificate: Cardinal)
        case anyPolicyMapping(certificate: Cardinal)
        case repeatedPolicy(certificate: Cardinal)
        case duplicateExtension(certificate: Cardinal, extnID: ISO.`8824`.`1`.ObjectIdentifier)
        case criticalExtension(certificate: Cardinal, extnID: ISO.`8824`.`1`.ObjectIdentifier)
        case nameNotPermitted(certificate: Cardinal, name: IETF.RFC.`5280`.GeneralName)
        case nameExcluded(certificate: Cardinal, name: IETF.RFC.`5280`.GeneralName)
        case malformedName(certificate: Cardinal, ISO.`8824`.`1`.Error)
        case malformedExtension(certificate: Cardinal, ISO.`8824`.`1`.Error)
        case nameComparisons(certificate: Cardinal)
    }
}
