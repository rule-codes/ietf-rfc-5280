import Fuzz_Support
import IETF_RFC_5280

/// Reads a certificate in DER.
@c(LLVMFuzzerTestOneInput)
public func fuzz(_ data: UnsafePointer<UInt8>?, _ size: Int) -> CInt {
    check(IETF.RFC.`5280`.Certificate.self, unsafe input(data, size))
    return 0
}
