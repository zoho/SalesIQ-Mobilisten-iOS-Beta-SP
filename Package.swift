// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

// Only needed for the main SDK, which is too large (>100 MB) to commit and is served as a release asset.
let mobilisten_version = "v11.2.0-beta"

let package = Package(
    name: "Mobilisten",
    platforms: [
        .iOS(.v15),
        .macCatalyst(.v15)
    ],
    products: [
        // App target
        .library(
            name: "Mobilisten",
            targets: ["Mobilisten", "MobilistenCore", "MobilistenCallsCore", "AVCallKitBridge"]),

        // App target, in addition to Mobilisten, when calls are used
        .library(
            name: "MobilistenCalls",
            targets: ["MobilistenCalls", "MeetingClient", "WebRTCExtras", "WebRTC"]),

        // Notification Service Extension target only
        .library(
            name: "MobilistenNotification",
            targets: ["MobilistenNotification"]),

        // Notification Content Extension target only
        .library(
            name: "MobilistenNotificationContent",
            targets: ["MobilistenNotificationContent"]),
    ],
    targets: [
        // SDK
        .binaryTarget(
            name: "Mobilisten",
            url: "https://github.com/zoho/SalesIQ-Mobilisten-iOS-Beta-SP/releases/download/\(mobilisten_version)/MobilistenMain.zip",
            checksum: "84c7d55553039c2419ffc6d26baac5d784fd7fbff05f47a44acb931078f9bc38"),
        .binaryTarget(
            name: "MobilistenCore",
            path: "Frameworks/MobilistenCore.zip"),
        .binaryTarget(
            name: "MobilistenCallsCore",
            path: "Frameworks/MobilistenCallsCore.zip"),
        .binaryTarget(
            name: "AVCallKitBridge",
            path: "Frameworks/AVCallKitBridge.zip"),

        // Extensions
        .binaryTarget(
            name: "MobilistenNotification",
            path: "Frameworks/MobilistenNotification.zip"),
        .binaryTarget(
            name: "MobilistenNotificationContent",
            path: "Frameworks/MobilistenNotificationContent.zip"),

        // Calls add-on
        .binaryTarget(
            name: "MobilistenCalls",
            path: "Frameworks/MobilistenCalls.zip"),
        .binaryTarget(
            name: "MeetingClient",
            path: "Frameworks/MeetingClient.zip"),
        .binaryTarget(
            name: "WebRTCExtras",
            path: "Frameworks/WebRTCExtras.zip"),
        .binaryTarget(
            name: "WebRTC",
            path: "Frameworks/WebRTC.zip"),
    ]
)
