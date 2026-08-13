// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MovieAppCore",
    platforms: [.iOS(.v17)],
    products: [
        .library(name: "Domain", targets: ["Domain"]),
        .library(name: "DataRemote", targets: ["DataRemote"]),
        .library(name: "DataLocal", targets: ["DataLocal"]),
        .library(name: "Presentation", targets: ["Presentation"]),
    ],
    targets: [
        .target(name: "Domain"),
        .target(name: "DataRemote", dependencies: ["Domain"]),
        .target(name: "DataLocal", dependencies: ["Domain"]),
        .target(name: "Presentation", dependencies: ["Domain"]),

        .testTarget(name: "DomainTests", dependencies: ["Domain"]),
        .testTarget(name: "DataRemoteTests", dependencies: ["DataRemote"]),
        .testTarget(name: "DataLocalTests", dependencies: ["DataLocal"]),
        .testTarget(name: "PresentationTests", dependencies: ["Presentation"]),
    ]
)