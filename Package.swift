// swift-tools-version:5.9
// Swift Package for the HiTechCloud Private PKI — Public Repository SDK. The sources live in swift/; this manifest sits at the
// repository root because SwiftPM resolves packages by git tag from the root.
import PackageDescription

let package = Package(
    name: "HiTechCloudPki",
    platforms: [.iOS(.v15), .macOS(.v12), .tvOS(.v15), .watchOS(.v8)],
    products: [
        .library(name: "HiTechCloudPki", targets: ["HiTechCloudPki"]),
    ],
    targets: [
        .target(
            name: "HiTechCloudPki",
            path: "swift/Sources/HiTechCloudPki"
        ),
        .testTarget(
            name: "HiTechCloudPkiTests",
            dependencies: ["HiTechCloudPki"],
            path: "swift/Tests/HiTechCloudPkiTests"
        ),
        .executableTarget(
            name: "HiTechCloudPkiExample",
            dependencies: ["HiTechCloudPki"],
            path: "swift/Examples/Basic"
        ),
    ]
)
