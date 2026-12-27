internal import ISO_8824_1
internal import ISO_8825_1

extension IETF.RFC.`5280` {
    enum UnknownElements {
        case refused

        case ignored
    }
}

extension IETF.RFC.`5280`.UnknownElements {
    init(_ certificateExtension: IETF.RFC.`5280`.Extension) {
        self = certificateExtension.critical ? .refused : .ignored
    }

    func sequence<T>(
        _ node: ISO.`8825`.`1`.Node,
        identifier: ISO.`8824`.`1`.Identifier,
        _ builder: (inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> T
    ) throws(ISO.`8824`.`1`.Error) -> T {
        try ISO.`8825`.`1`.DER.sequence(node, identifier: identifier) { (nodes: inout ISO.`8825`.`1`.Node.Collection.Iterator) throws(ISO.`8824`.`1`.Error) -> T in
            let value = try builder(&nodes)
            if self == .ignored {
                while nodes.next() != nil {}
            }
            return value
        }
    }

    func elements<T>(
        of node: ISO.`8825`.`1`.Node,
        identifier: ISO.`8824`.`1`.Identifier,
        _ element: (ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> T
    ) throws(ISO.`8824`.`1`.Error) -> [T] {
        guard node.identifier == identifier, case .constructed(let nodes) = node.content else {
            throw ISO.`8824`.`1`.Error.unexpectedFieldType(node.identifier)
        }
        return try nodes.map { (node: ISO.`8825`.`1`.Node) throws(ISO.`8824`.`1`.Error) -> T in try element(node) }
    }
}
