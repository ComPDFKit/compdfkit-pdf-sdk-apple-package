// swift-tools-version: 5.5
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription
let package = Package(
    name: "ComPDFKit",
    platforms: [.iOS(.v15)],
    products: [
        .library(
            name: "ComPDFKit",
            targets: ["ComPDFKit"]),
        .library(
            name: "ComPDFKit_Tools",
            targets: ["ComPDFKit", "ComPDFKit_Tools"]),
    ],
    targets: [
        .binaryTarget(
            name: "ComPDFKit",
            url: "https://file.compdf.com/cocoapods/ios/compdfkit_pdf_sdk/3.2.1/ComPDFKit.xcframework.zip",
            checksum: "2a2c0f8dbf4d3d65be5ad7aa1001b296e6d099de32893d596882918b2ee67fc3"),
        .binaryTarget(
            name: "ComPDFKit_Tools",
            url: "https://file.compdf.com/cocoapods/ios/compdfkit_pdf_sdk/3.2.1/ComPDFKit_Tools.xcframework.zip",
            checksum: "39c0eff31399d7c0ae373cc2a5e92c5945d35bfd0bf6133de64494a0c85bb0b8"),
    ]
)

