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
            url: "https://github.com/sunnyside-io/privacy-boost-sdk/releases/download/v1.3.5/PrivacyBoostFFI.xcframework.zip",
            checksum: "81ecc4dd4dc00bd2f626fc084aeffe7b0e898dc83f10de42f78ccfd41596bf86"
        ),
    ]
)
