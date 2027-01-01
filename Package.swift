// swift-tools-version: 6.4
import PackageDescription

let package = Package(
    name: "exponential",
    platforms: [.macOS(.v27), .iOS(.v27), .tvOS(.v27), .watchOS(.v27), .visionOS(.v27)],
    products: [
        .library(name: "Exponential", targets: ["Exponential"]),
        .library(name: "Exponential Test Support", targets: ["Exponential Test Support"]),
    ],
    dependencies: [],
    targets: [
        .target(
            name: "Exponential",
            dependencies: [.target(name: "Exponential Shims")],
            path: "Sources/Exponential",
            swiftSettings: [.enableExperimentalFeature("Extern")]
        ),
        .target(
            name: "Exponential Shims",
            path: "Sources/Exponential Shims",
            publicHeadersPath: "include",
            linkerSettings: [.linkedLibrary("m", .when(platforms: [.linux]))]
        ),
        .target(
            name: "Exponential Test Support",
            dependencies: [.target(name: "Exponential")],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Exponential Tests",
            dependencies: [.target(name: "Exponential"), .target(name: "Exponential Test Support")],
            path: "Tests/Exponential Tests"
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
