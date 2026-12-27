# ietf-rfc-5280

Use this package when you read or write the DER structures of X.509 certificates and certificate revocation lists as profiled by RFC 5280, and need to know which parts of a value the profile allows.

Class: standard.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/ietf-rfc-5280", branch: "main")`
- `.product(name: "IETF RFC 5280", package: "ietf-rfc-5280")`

## Products

- `IETF RFC 5280` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### IETF_RFC_5280

- `IETF.RFC.5280` (enum)
- `IETF.RFC.5280.AccessDescription` (struct)
- `IETF.RFC.5280.AccessDescription.ID` (enum)
- `IETF.RFC.5280.AlgorithmIdentifier` (struct)
- `IETF.RFC.5280.Attribute` (struct)
- `IETF.RFC.5280.AttributeTypeAndValue` (struct)
- `IETF.RFC.5280.AuthorityInformationAccess` (struct)
- `IETF.RFC.5280.AuthorityKeyIdentifier` (struct)
- `IETF.RFC.5280.BasicConstraints` (struct)
- `IETF.RFC.5280.CRLDistributionPoints` (struct)
- `IETF.RFC.5280.CRLNumber` (struct)
- `IETF.RFC.5280.CRLReason` (struct)
- `IETF.RFC.5280.Certificate` (struct)
- `IETF.RFC.5280.Certificate.SerialNumber` (struct)
- `IETF.RFC.5280.Certificate.Version` (struct)
- `IETF.RFC.5280.CertificateIssuer` (struct)
- `IETF.RFC.5280.CertificateList` (struct)
- `IETF.RFC.5280.CertificatePolicies` (struct)
- `IETF.RFC.5280.DeltaCRLIndicator` (struct)
- `IETF.RFC.5280.DirectoryString` (enum)
- `IETF.RFC.5280.DisplayText` (enum)
- `IETF.RFC.5280.DistributionPoint` (struct)
- `IETF.RFC.5280.DistributionPoint.Error` (enum)
- `IETF.RFC.5280.DistributionPoint.Name` (enum)
- `IETF.RFC.5280.EDIPartyName` (struct)
- `IETF.RFC.5280.ExtendedKeyUsage` (struct)
- `IETF.RFC.5280.ExtendedKeyUsage.ID` (enum)
- `IETF.RFC.5280.Extension` (struct)
- `IETF.RFC.5280.Extension.Criticality` (enum)
- `IETF.RFC.5280.Extension.ID` (enum)
- `IETF.RFC.5280.FreshestCRL` (struct)
- `IETF.RFC.5280.GeneralName` (enum)
- `IETF.RFC.5280.GeneralSubtree` (struct)
- `IETF.RFC.5280.InhibitAnyPolicy` (struct)
- `IETF.RFC.5280.InvalidityDate` (struct)
- `IETF.RFC.5280.IssuerAlternativeName` (struct)
- `IETF.RFC.5280.IssuingDistributionPoint` (struct)
- `IETF.RFC.5280.KeyUsage` (struct)
- `IETF.RFC.5280.Name` (struct)
- `IETF.RFC.5280.NameConstraints` (struct)
- `IETF.RFC.5280.NameConstraints.DNSName` (enum)
- `IETF.RFC.5280.NameConstraints.IPAddress` (enum)
- `IETF.RFC.5280.NameConstraints.URI` (enum)
- `IETF.RFC.5280.NoticeReference` (struct)
- `IETF.RFC.5280.OtherName` (struct)
- `IETF.RFC.5280.Path` (struct)
- `IETF.RFC.5280.Path.Error` (enum)
- `IETF.RFC.5280.PolicyConstraints` (struct)
- `IETF.RFC.5280.PolicyInformation` (struct)
- `IETF.RFC.5280.PolicyInformation.ID` (enum)
- `IETF.RFC.5280.PolicyMappings` (struct)
- `IETF.RFC.5280.PolicyMappings.Mapping` (struct)
- `IETF.RFC.5280.PolicyQualifierInfo` (struct)
- `IETF.RFC.5280.PolicyQualifierInfo.ID` (enum)
- `IETF.RFC.5280.ReasonFlags` (struct)
- `IETF.RFC.5280.RelativeDistinguishedName` (struct)
- `IETF.RFC.5280.SubjectAlternativeName` (struct)
- `IETF.RFC.5280.SubjectDirectoryAttributes` (struct)
- `IETF.RFC.5280.SubjectKeyIdentifier` (struct)
- `IETF.RFC.5280.SubjectPublicKeyInfo` (struct)
- `IETF.RFC.5280.TBSCertList` (struct)
- `IETF.RFC.5280.TBSCertList.RevokedCertificate` (struct)
- `IETF.RFC.5280.TBSCertificate` (struct)
- `IETF.RFC.5280.Time` (enum)
- `IETF.RFC.5280.TrustAnchor` (struct)
- `IETF.RFC.5280.UserNotice` (struct)
- `IETF.RFC.5280.Validity` (struct)

## Left out

`Tests/Fixtures/Standard.json` names, for each section of RFC 5280, the code and the tests that show it, or why it is left out; `rule codes standard` checks it. Four sections are not done yet, each with an open issue: [7.1](https://github.com/rule-codes/Issues/issues/362), [7.4](https://github.com/rule-codes/Issues/issues/363), [A.1](https://github.com/rule-codes/Issues/issues/364) and [B](https://github.com/rule-codes/Issues/issues/365).

Another package holds it:

- Converting internationalized domain names (RFC 5280, 7.2 and 7.3): `ietf-rfc-5890`.
- Converting IRIs to URIs (7.4): `ietf-rfc-3987`.
- The identifiers of the naming attributes (Appendix A.1), the string types and the sizes of object identifiers (Appendix B): `iso-8824-1` (`ObjectIdentifier.NameAttributes`).
- Algorithm identifiers and key formats (4.1.1.2): the packages of the documents that define them, such as `ietf-rfc-5480` and `ietf-rfc-5758`.
- The OCSP protocol behind `id-ad-ocsp`: `ietf-rfc-6960`.
- Finding the certificates of a path: `ietf-rfc-4158`; section 6.1 places it outside the algorithm.

Its document has no package yet:

- The string preparation of RFC 4518 (7.1). A directory string is compared without case, without leading, trailing and repeated spaces and without regard to its string type, but a soft hyphen and a no-break space still tell two values apart, where RFC 4518 maps them to nothing and to a space.
- The SmtpUTF8Mailbox type of RFC 9598.
- The noRevAvail extension of RFC 9608.
- Unsigned certificates (RFC 9925). A validator must not accept that algorithm as a signature; that rests on the function the caller gives.
- The types of the X.400 address (Appendix A.1, ORAddress), which are ITU-T X.411's; the value is kept as it is.

Advice, or a duty that this code cannot carry out:

- The duties of an authority: unique serial numbers and names, key backup, when to issue CRLs, and the security considerations of section 8.
- Fetching over HTTP, FTP or LDAP, media types and file names, and how names and notices are displayed (4.2.1.13, 4.2.2 and 5.2.7).

What `isRFC5280Conformant` of a certificate or a CRL does not judge, because one value does not show it or the RFC only advises it:

- The encoding of a DirectoryString: a TeletexString, BMPString or UniversalString is allowed where an earlier certificate used it (4.1.2.4), which one certificate does not show.
- Whether a host name in a URI is fully qualified: a name of one label is accepted.
- Whether a self-issued certificate without an authority key identifier is self-signed: no signature is verified.
- Which keys sign certificates or CRLs, so keyUsage is not demanded of a certificate authority.
- That an explicitText is in Unicode normalization form C, and that a user notice has no noticeRef, which the RFC only advises.
- What the SHOULD clauses of sections 4 and 5 advise, except that no control character is allowed in explicitText.

What `KeyUsage` and `ReasonFlags` do not do:

- Appendix B asks to ignore unknown bits in a non-critical extension. Both refuse them: the types hold only the named bits and do not know the criticality of the extension around them, and refusing is the safe side. `Extension` keeps the value as it is.

What `Path.validate` and the purpose checks leave out:

- A version 1 or version 2 intermediate certificate is refused, and no caller can vouch for one. RFC 5280 (6.1.4 (k)) allows refusing all of them.
- A name constraint for one single mailbox is no longer defined (RFC 9549). It still holds for an rfc822Name as RFC 5280 states it, and refuses every SmtpUTF8Mailbox at its host, permitted or excluded.
- The initial name constraints (`within`) cannot state an empty permitted set for a name form, because `NameConstraints` cannot.
- The extendedKeyUsage of a CA certificate does not restrict the certificates below it: RFC 5280 states no such rule.
- `Path.validate` checks revocation only where the caller gives the check, such as `Revocation.status` here or an answer of OCSP.
- Policy qualifiers are not returned, which RFC 9618 section 4.2 allows: `Path.Output` names the policies only. A critical certificatePolicies with a qualifier other than a CPS pointer or a user notice is refused.
- The valid_policy_tree is not returned. Policies are processed with the policy graph of RFC 9618, and section 5.6 deprecates the tree.
- The two signature algorithm fields of a certificate are not compared; `Certificate.hasConsistentSignatureAlgorithm` does that.

What CRL validation (`Revocation.status`, section 6.3 with step (f) as RFC 10007 replaces it) leaves out:

- Nothing is fetched (6.3.3 (a)). A CRL past its nextUpdate, or without one, is not used, also where a delta CRL could bring it up to date.
- A delta CRL the caller holds is applied whether or not the certificate or the CRL names one in freshestCRL, and a missing one does not make the status undetermined. A delta CRL is only combined with a CRL as issued, not with a locally constructed one.
- Every reason code is asked for; the check cannot be limited to some reasons (6.3.2).
- The path of a CRL issuer is built from the certificates the caller gives, by name, and at most 64 candidate paths are tried for one CRL and one trust anchor. Finding certificates is `ietf-rfc-4158`'s.
- Certificates whose statuses depend on each other in a circle are undetermined, with one exception: a CRL issuer whose own certificate names it as its cRLIssuer may sign the CRL that decides its status.
- An entry of an indirect CRL is matched by the directory names of its certificateIssuer, not by other forms of alternative name. A CRL that is not indirect and carries certificateIssuer is not used.

What comparing names leaves out (`matches(_:)` and `Name.isWithin(_:)` compare as section 7 says, with 7.2, 7.3 and 7.5 as RFC 9549 replaces them; `==` compares the encoded values):

- A TeletexString is compared by its bytes: its character set is not decoded.
- An internationalized host name that a URI writes percent-encoded is not converted to its A-labels, and of the LDAP scheme only the default port is normalized.

## Notice

The certificates and CRLs in the `PKITS` files of `Tests/IETF RFC 5280 Tests` come from the Public Key Interoperability Test Suite (PKITS) of the National Institute of Standards and Technology, a work of the United States government that is not subject to copyright in the United States (17 U.S.C. 105).
