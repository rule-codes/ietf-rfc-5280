internal import ISO_8824_1

extension IETF.RFC.`5280`.Path.Policy {
    struct Graph {
        private var above: [[ISO.`8824`.`1`.ObjectIdentifier: Node]] = []

        private var leaves: [ISO.`8824`.`1`.ObjectIdentifier: Node]

        init() {
            let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
            self.leaves = [anyPolicy: Node(parents: [], expected: [anyPolicy])]
        }
    }
}

extension IETF.RFC.`5280`.Path.Policy.Graph {
    var isEmpty: Bool {
        self.leaves.isEmpty
    }

    mutating func append(asserting policies: [ISO.`8824`.`1`.ObjectIdentifier], admitsAnyPolicy: Bool) {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        var expecting: [ISO.`8824`.`1`.ObjectIdentifier: [ISO.`8824`.`1`.ObjectIdentifier]] = [:]
        for (policy, node) in self.leaves {
            for expected in node.expected {
                expecting[expected, default: []].append(policy)
            }
        }
        var level: [ISO.`8824`.`1`.ObjectIdentifier: Node] = [:]
        for policy in policies where policy != anyPolicy {
            if let parents = expecting[policy] {
                level[policy] = Node(parents: parents, expected: [policy])
            } else if self.leaves[anyPolicy] != nil {
                level[policy] = Node(parents: [anyPolicy], expected: [policy])
            }
        }
        if admitsAnyPolicy, policies.contains(anyPolicy) {
            for (policy, parents) in expecting where level[policy] == nil {
                level[policy] = Node(parents: parents, expected: [policy])
            }
        }
        self.above.append(self.leaves)
        self.leaves = level
    }

    mutating func map(
        _ mappings: [ISO.`8824`.`1`.ObjectIdentifier: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier>],
        permitted: Bool
    ) {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        for (issuer, subjects) in mappings {
            if !permitted {
                self.leaves[issuer] = nil
            } else if self.leaves[issuer] != nil {
                self.leaves[issuer]?.expected = subjects
            } else if self.leaves[anyPolicy] != nil {
                self.leaves[issuer] = Node(parents: [anyPolicy], expected: subjects)
            }
        }
    }

    var authorityConstrainedPolicies: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier> {
        let anyPolicy = IETF.RFC.`5280`.PolicyInformation.ID.anyPolicy
        var reached = Swift.Set(self.leaves.keys)
        var found: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier> = []
        if reached.contains(anyPolicy) {
            found.insert(anyPolicy)
        }
        for level in (self.above + [self.leaves]).reversed() {
            var above: Swift.Set<ISO.`8824`.`1`.ObjectIdentifier> = []
            for (policy, node) in level where reached.contains(policy) {
                if policy != anyPolicy, node.parents == [anyPolicy] {
                    found.insert(policy)
                }
                above.formUnion(node.parents)
            }
            reached = above
        }
        return found
    }
}
