import ISO_8824
import ISO_8825

@testable import IETF_RFC_5280

func derBytes<Value: ISO.`8825`.DER.Serializable>(of value: Value) throws(Value.Failure) -> [UInt8] {
    var serializer = ISO.`8825`.DER.Serializer()
    try serializer.serialize(value)
    return serializer.serializedBytes
}

func roundTrips<T: ISO.`8825`.DER.Parseable & ISO.`8825`.DER.Serializable & Equatable>(_ value: T) throws(T.Failure) -> Bool {
    let bytes = try derBytes(of: value)
    let reparsed = try T(derEncoded: bytes)
    let reserialized = try derBytes(of: reparsed)
    return reparsed == value && reserialized == bytes
}
