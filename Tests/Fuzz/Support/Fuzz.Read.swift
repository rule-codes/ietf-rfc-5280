public import ISO_8824_1
public import ISO_8825_1

/// The bytes libFuzzer gives, as an array.
public func input(_ data: UnsafePointer<UInt8>?, _ size: Int) -> [UInt8] {
    guard let data = unsafe data else { return [] }
    return unsafe Array(UnsafeBufferPointer(start: data, count: size))
}

/// Reads DER bytes as a value. A value that was read is written and reads again as the same value.
public func check<Value>(_ type: Value.Type, _ bytes: [UInt8])
where Value: ISO.`8825`.`1`.DER.Parseable & ISO.`8825`.`1`.DER.Serializable & Equatable,
    Value.ASN1Failure == ISO.`8824`.`1`.Error {
    let value: Value
    do {
        value = try Value(derEncoded: bytes)
    } catch {
        return
    }

    var serializer = ISO.`8825`.`1`.DER.Serializer()
    do throws(ISO.`8824`.`1`.Error) {
        try serializer.serialize(value)
    } catch {
        preconditionFailure("a \(Value.self) that was read is not written: \(error)")
    }
    do {
        let again = try Value(derEncoded: serializer.serializedBytes)
        precondition(again == value, "a written \(Value.self) reads as another value")
    } catch {
        preconditionFailure("a written \(Value.self) is refused: \(error)")
    }
}
