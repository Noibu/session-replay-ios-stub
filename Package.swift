// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "NoibuSessionReplayPreview",
    platforms: [.iOS(.v14)],
    products: [
        .library(name: "NoibuSessionReplayStub", targets: ["NoibuSessionReplayStub"]),
    ],
    targets: [
        .target(name: "NoibuSessionReplayStub", path: "Sources/NoibuSessionReplayPreview"),
    ]
)
