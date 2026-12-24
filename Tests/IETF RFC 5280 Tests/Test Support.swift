import ISO_8824_1
import ISO_8825_1

@testable import IETF_RFC_5280

func derBytes<Value: ISO.`8825`.`1`.DER.Serializable>(of value: Value) throws(Value.ASN1Failure) -> [UInt8] {
    var serializer = ISO.`8825`.`1`.DER.Serializer()
    try serializer.serialize(value)
    return serializer.serializedBytes
}

func roundTrips<T: ISO.`8825`.`1`.DER.Parseable & ISO.`8825`.`1`.DER.Serializable & Equatable>(_ value: T) throws(T.ASN1Failure) -> Bool {
    let bytes = try derBytes(of: value)
    let reparsed = try T(derEncoded: bytes)
    let reserialized = try derBytes(of: reparsed)
    return reparsed == value && reserialized == bytes
}
