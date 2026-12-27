// swift-tools-version: 6.4

import PackageDescription

// RFC 5280 - Internet X.509 Public Key Infrastructure
// Certificate and Certificate Revocation List (CRL) Profile
// https://www.rfc-editor.org/rfc/rfc5280
let package = Package(
    name: "ietf-rfc-5280",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IETF RFC 5280",
            targets: ["IETF RFC 5280"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        // ISO 8824 (X.680) value law and ISO 8825 (X.690) DER encoding law.
        // Published on main this session, so canonical URLs (branch: main) per
        // [PKG-DEP-009]; the mirror config resolves them to the local trees.
        .package(url: "https://github.com/rule-codes/iso-8824-1", branch: "main"),
        .package(url: "https://github.com/rule-codes/iso-8825-1", branch: "main"),
        // Name-constraint matching law (§4.2.1.10): dNSName uses the
        // preferred name syntax of RFC 1034 as modified by RFC 1123.
        .package(url: "https://github.com/rule-codes/ietf-rfc-1123", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-3986", branch: "main"),
        // String preparation of names (§7.1) and A-labels of international hosts (§7.4).
        .package(url: "https://github.com/rule-codes/ietf-rfc-4518", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5890", branch: "main"),
        .package(url: "https://github.com/rule-codes/ietf-rfc-5321", branch: "main"),
        //    The IP address owners are the RFC packages themselves; the
        //    `-standard` umbrellas over them are re-export shims, so depending
        //    on them would be an edge to a re-export rather than to the owner.
        .package(url: "https://github.com/rule-codes/ietf-rfc-791", branch: "main", traits: ["Coder"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-4291", branch: "main", traits: ["Coder"]),
        // The iPAddress matching law (§4.2.1.10) bridges ASN.1 octet content
        // (UInt8) into the byte-domain `Byte` substrate the IPv4/IPv6 address
        // parsers require ([API-BYTE-003]/[API-BYTE-008]) — a boundary surface
        // with an independent Byte-domain judgment, so the previously-deferred
        // Byte primitives dep is now taken (canonical URL per [PKG-DEP-009]).
        .package(url: "https://github.com/rule-codes/byte", branch: "main"),
        // INTEGER (0..MAX) fields (pathLenConstraint, BaseDistance, SkipCerts) are Cardinal.
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        // `Time` converts from and to a `Time.Instant` through the Gregorian calendar.
        .package(url: "https://github.com/rule-codes/time", branch: "main"),
        .package(url: "https://github.com/rule-codes/calendar", branch: "main", traits: ["Gregorian"]),
        .package(url: "https://github.com/rule-codes/ietf-rfc-8017", branch: "main"),
        .package(url: "https://github.com/rule-codes/product", branch: "main", traits: ["Macro"]),
    ],
    targets: [
        .target(
            name: "IETF RFC 5280",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "ISO 8824-1", package: "iso-8824-1"),
                .product(name: "ISO 8825-1", package: "iso-8825-1"),
                .product(name: "IETF RFC 1123", package: "ietf-rfc-1123"),
                .product(name: "IETF RFC 3986", package: "ietf-rfc-3986"),
                .product(name: "IETF RFC 4518", package: "ietf-rfc-4518"),
                .product(name: "IETF RFC 5890", package: "ietf-rfc-5890"),
                .product(name: "IETF RFC 5321", package: "ietf-rfc-5321"),
                .product(name: "IETF RFC 791", package: "ietf-rfc-791"),
                .product(name: "IETF RFC 4291", package: "ietf-rfc-4291"),
                .product(name: "Byte", package: "byte"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Time", package: "time"),
                .product(name: "Calendar Gregorian", package: "calendar"),
                .product(name: "Product Macro", package: "product"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 5280 Tests",
            dependencies: [
                .product(name: "IETF RFC 791", package: "ietf-rfc-791"),
                .product(name: "IETF RFC 4291", package: "ietf-rfc-4291"),
                .product(name: "ISO 8825-1", package: "iso-8825-1"),
                .product(name: "ISO 8824-1", package: "iso-8824-1"),
                .target(name: "IETF RFC 5280"),
                .product(name: "IETF RFC 791 Standard Library Integration", package: "ietf-rfc-791"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Time", package: "time"),
                .product(name: "IETF RFC 8017", package: "ietf-rfc-8017"),
            ]
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
