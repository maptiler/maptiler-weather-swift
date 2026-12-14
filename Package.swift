// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "MapTilerWeather",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "MapTilerWeather",
            targets: ["MapTilerWeather"])
    ],
    dependencies: [
        // Production URL for MapTiler SDK
        .package(url: "https://github.com/maptiler/maptiler-sdk-swift.git", branch: "main")
    ],
    targets: [
        .target(
            name: "MapTilerWeather",
            dependencies: [
                .product(name: "MapTilerSDK", package: "maptiler-sdk-swift")
            ],
            exclude: [
                // Source map is kept in the repo for debugging only, not shipped in the bundle.
                "Resources/maptiler-weather.umd.min.js.map"
            ],
            resources: [
                .process("Resources")
            ]
        ),
        .testTarget(
            name: "MapTilerWeatherTests",
            dependencies: ["MapTilerWeather"]
        )
    ]
)
