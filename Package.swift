// swift-tools-version: 6.0
import PackageDescription

// The Kanban core (PMTCore), its tests and the `pmt` command moved to the frequent-finder repository.
// This package is now only the OpenPMTools app, which will be retired when Frequent Finder Deck replaces it.
let package = Package(
    name: "OpenPMTools",
    platforms: [.macOS(.v15)],
    products: [
        .executable(name: "OpenPMTools", targets: ["OpenPMTools"]),
    ],
    dependencies: [.package(path: "../frequent-finder")],
    targets: [
        .executableTarget(name: "OpenPMTools",
                          dependencies: [.product(name: "PMTCore", package: "frequent-finder"),
                                         .product(name: "FFCore", package: "frequent-finder")],
                          path: "Sources/OpenPMToolsApp"),
    ],
    swiftLanguageModes: [.v5]
)
