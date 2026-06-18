// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "SwipeDiscover",
    platforms: [
        .iOS(.v17)
    ],
    targets: [
        .executableTarget(
            name: "SwipeDiscover",
            path: "Sources/SwipeDiscover"
        )
    ]
)
