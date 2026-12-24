internal import ISO_8824_1

extension IETF.RFC.`5280`.Path.Policy.Graph {
    struct Node {
        var parents: [ISO.`8824`.`1`.ObjectIdentifier]
        var expected: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>
    }
}
