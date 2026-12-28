import Fuzz_Support
import IETF_RFC_5280

/// Reads a certificate revocation list in DER.
@c(LLVMFuzzerTestOneInput)
public func fuzz(_ data: UnsafePointer<UInt8>?, _ size: Int) -> CInt {
    check(IETF.RFC.`5280`.CertificateList.self, unsafe input(data, size))
    return 0
}
