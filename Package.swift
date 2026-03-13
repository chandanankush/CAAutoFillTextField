// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "CAAutoFillTextField",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        .library(
            name: "CAAutoFillTextField",
            targets: ["CAAutoFillTextField"]
        )
    ],
    targets: [
        .target(
            name: "CAAutoFillTextField",
            path: "CAAutoFillTextField/Classes/AutoCompleteTextField"
        )
    ]
)
