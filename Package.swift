// swift-tools-version: 5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
let package = Package(
    name: "ComPDFKit",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "ComPDFKit",
            targets: ["ComPDFKit", "ComPDFKit_Tools"]),
    ],
    targets: [
        .binaryTarget(
            name: "ComPDFKit",
            url: "https://file.compdf.com/cocoapods/ios/compdfkit_pdf_sdk/3.3.0/ComPDFKit.xcframework.zip",
            checksum: "c06a24bd1d1b02115c004ca9101666241c543c7ee440cd70ee028bb26d907f52"),
        .binaryTarget(
            name: "ComPDFKit_Tools",
            url: "https://file.compdf.com/cocoapods/ios/compdfkit_pdf_sdk/3.3.0/ComPDFKit_Tools.xcframework.zip",
            checksum: "106f06504cc8f93a1522c57e4b219ec718eb217dc26492ed442d2ea23fe947a8"),
    ]
)

