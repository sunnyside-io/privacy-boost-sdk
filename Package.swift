// swift-tools-version:5.7
import PackageDescription

let package = Package(
    name: "PrivacyBoost",
    platforms: [
        .iOS(.v16),
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "PrivacyBoost",
            targets: ["PrivacyBoost", "PrivacyBoostFFI"]
        ),
        .library(
            name: "PrivacyBoostDefaults",
            targets: ["PrivacyBoostDefaults"]
        ),
    ],
    targets: [
        .target(
            name: "PrivacyBoost",
            dependencies: ["PrivacyBoostFFI"],
            path: "Sources/PrivacyBoost"
        ),
        .target(
            name: "PrivacyBoostDefaults",
            dependencies: ["PrivacyBoost"],
            path: "Sources/PrivacyBoostDefaults"
        ),
        .binaryTarget(
            name: "PrivacyBoostFFI",
            url: "https://github.com/sunnyside-io/privacy-boost-sdk/releases/download/v1.3.4/PrivacyBoostFFI.xcframework.zip",
            checksum: "98f00f7f8182e3537de7fed80a67abda8ec8397d3ae0ec9b6350f4e29e46a4fe"
        ),
    ]
)
