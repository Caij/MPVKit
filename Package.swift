// swift-tools-version:5.9

import PackageDescription

let package = Package(
    name: "MPVKit",
    platforms: [.macOS(.v12), .iOS(.v15), .tvOS(.v15), .visionOS(.v1)],
    products: [
        .library(
            name: "MPVKit",
            targets: ["_MPVKit"]
        ),
        .library(
            name: "MPVKit-GPL",
            targets: ["_MPVKit-GPL"]
        ),
    ],
    targets: [
        .target(
            name: "_MPVKit",
            dependencies: [
                "Libmpv", "_FFmpeg",
            ],
            path: "Sources/_MPVKit",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreAudio"),
            ]
        ),
        .target(
            name: "_FFmpeg",
            dependencies: [
                "Libavcodec", "Libavfilter", "Libavformat", "Libavutil", "Libswresample", "Libswscale",
                "Libplacebo",
                "Libmbedtls",
            ],
            path: "Sources/_FFmpeg",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("Security"),
                .linkedLibrary("iconv"),
                .linkedLibrary("z"),
                .linkedLibrary("c++"),
            ]
        ),
        .target(
            name: "_MPVKit-GPL",
            dependencies: [
                "Libmpv-GPL", "_FFmpeg-GPL",
            ],
            path: "Sources/_MPVKit-GPL",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreAudio"),
            ]
        ),
        .target(
            name: "_FFmpeg-GPL",
            dependencies: [
                "Libavcodec-GPL", "Libavfilter-GPL", "Libavformat-GPL", "Libavutil-GPL", "Libswresample-GPL", "Libswscale-GPL",
                "Libplacebo",
                "Libsmbclient", "Libmbedtls",
            ],
            path: "Sources/_FFmpeg-GPL",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("Security"),
                .linkedLibrary("iconv"),
                .linkedLibrary("resolv"),
                .linkedLibrary("z"),
                .linkedLibrary("c++"),
            ]
        ),

        .binaryTarget(
            name: "Libmpv-GPL",
            url: "https://github.com/mpvkit/MPVKit/releases/download/1.1.1/Libmpv-GPL.xcframework.zip",
            checksum: "bc09b27cda018bde9e2e97e71427e17eef0ee716f1a07aa2b7149e4ecad88dc8"
        ),
        .binaryTarget(
            name: "Libavcodec-GPL",
            url: "https://github.com/mpvkit/MPVKit/releases/download/1.1.1/Libavcodec-GPL.xcframework.zip",
            checksum: "3fdf4fcbb4d8747bde8d82a2c62f66c97646f7731d46e295cad0df2eab967400"
        ),
        .binaryTarget(
            name: "Libavformat-GPL",
            url: "https://github.com/mpvkit/MPVKit/releases/download/1.1.1/Libavformat-GPL.xcframework.zip",
            checksum: "aca8f63dd14013351e248c3ac8e6e64f9db9bb082421190500dd4194f904a8ac"
        ),
        .binaryTarget(
            name: "Libavfilter-GPL",
            url: "https://github.com/mpvkit/MPVKit/releases/download/1.1.1/Libavfilter-GPL.xcframework.zip",
            checksum: "f14a36b8a5595a2650ead4836bf3fa0135068731e0cd6bed97b9e69b82ba7c68"
        ),
        .binaryTarget(
            name: "Libavutil-GPL",
            url: "https://github.com/mpvkit/MPVKit/releases/download/1.1.1/Libavutil-GPL.xcframework.zip",
            checksum: "bbe0a36f9f17a0c508d9803d23ac8e22309f8a6997a838e38a60b5d843b62d8b"
        ),
        .binaryTarget(
            name: "Libswresample-GPL",
            url: "https://github.com/mpvkit/MPVKit/releases/download/1.1.1/Libswresample-GPL.xcframework.zip",
            checksum: "1cb1c656345875e6e17d7b2d35046e04bd903b7d220d4a7bae04b5670aa87364"
        ),
        .binaryTarget(
            name: "Libswscale-GPL",
            url: "https://github.com/mpvkit/MPVKit/releases/download/1.1.1/Libswscale-GPL.xcframework.zip",
            checksum: "5dee64d7bc6154da86bdf6510e718b744ddb8823593018d934dbd823f656a012"
        ),
        //AUTO_GENERATE_TARGETS_BEGIN//

        .binaryTarget(
            name: "Libmbedtls",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libmbedtls.xcframework.zip",
            checksum: "44d7aa4048eeaf9b7a33f9bbc20b88840f2243ee9f8905e0df61f2989d390aea"
        ),

        .binaryTarget(
            name: "Libsmbclient",
            url: "https://github.com/mpvkit/libsmbclient-build/releases/download/4.15.13-2512/Libsmbclient.xcframework.zip",
            checksum: "3a53375fab11bc888cc553664ea5dd902208d04f0cc21ec746302bf356246b6f"
        ),

        .binaryTarget(
            name: "Libplacebo",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libplacebo.xcframework.zip",
            checksum: "ec9b197cf111d09d2fabe84e195322284bec6f18cfb2b4f186f5f946f3846e22"
        ),

        .binaryTarget(
            name: "Libavcodec",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libavcodec.xcframework.zip",
            checksum: "b29a2e70bd233a6adf24f7f7ffac3848df7c4e3e4300280e6958740e713074cc"
        ),
        .binaryTarget(
            name: "Libavformat",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libavformat.xcframework.zip",
            checksum: "cba8faeca2ea30493cc8f2dd31fbb08ffdfd883fc0f2cca3652962dac602597e"
        ),
        .binaryTarget(
            name: "Libavfilter",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libavfilter.xcframework.zip",
            checksum: "6a579792384c0581eb8e0dd0531cfead198ae61d105d7d1c1930876c014874ea"
        ),
        .binaryTarget(
            name: "Libavutil",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libavutil.xcframework.zip",
            checksum: "10a203ec8622ebdba41d6800f7ecf75314abb7e8524666a5cffdd72b8333e3b8"
        ),
        .binaryTarget(
            name: "Libswresample",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libswresample.xcframework.zip",
            checksum: "75f44099757076a96229e928f2e84f3e874d08b68b384c97d512f819dc6c1a9c"
        ),
        .binaryTarget(
            name: "Libswscale",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libswscale.xcframework.zip",
            checksum: "294d877fb1aa5b8bf4b0966b56d1d5b86e6f110e3950706b569ae10c059f720f"
        ),

        .binaryTarget(
            name: "Libmpv",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.2/Libmpv.xcframework.zip",
            checksum: "a67c74e3079335a03c8d3b98d1cd92ec8fd28bf04a768d649eea02857f4b2b50"
        ),
        //AUTO_GENERATE_TARGETS_END//
    ]
)
