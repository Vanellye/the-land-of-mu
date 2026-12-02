// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "MuAudioCore",
    platforms: [.iOS(.v16)],
    products: [.library(name: "MuAudioCore", targets: ["MuAudioCore"])],
    targets: [
        .target(name: "MuAudioCore", path: "ios/Sources/MuAudioCore"),
        .testTarget(name: "MuAudioCoreTests", dependencies: ["MuAudioCore"], path: "ios/Tests/MuAudioCoreTests")
    ]
)
