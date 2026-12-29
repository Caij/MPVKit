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
                "Libass", "Libfreetype", "Libfribidi", "Libharfbuzz", "Libunibreak",
                "Libplacebo",
                "gmp", "nettle", "hogweed", "gnutls",
            ],
            path: "Sources/_FFmpeg",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CoreText"),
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
                "Libass", "Libfreetype", "Libfribidi", "Libharfbuzz", "Libunibreak",
                "Libplacebo",
                "Libsmbclient", "gmp", "nettle", "hogweed", "gnutls",
            ],
            path: "Sources/_FFmpeg-GPL",
            linkerSettings: [
                .linkedFramework("AudioToolbox"),
                .linkedFramework("CoreFoundation"),
                .linkedFramework("CoreText"),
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
            name: "gmp",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/gmp.xcframework.zip",
            checksum: "ad33c7a08f4cdcb9924c8f0e6d9a054dad33d7794b97667bf8b6fb2b236ae585"
        ),

        .binaryTarget(
            name: "nettle",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/nettle.xcframework.zip",
            checksum: "0fdf3ebf8bd7b8bc8eee837cf27261cb4c52ae520b6576a2f468656aa1691e02"
        ),
        .binaryTarget(
            name: "hogweed",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/hogweed.xcframework.zip",
            checksum: "25727c9fa67287fa0a4f4722f88bb8be669b23cd7e837e2d00870eb8a25d3f27"
        ),

        .binaryTarget(
            name: "gnutls",
            url: "https://github.com/mpvkit/gnutls-build/releases/download/3.8.11/gnutls.xcframework.zip",
            checksum: "3dbec5809339189bf9679e218c6cff387ebf8fb72745927835afc2678f5c9f4d"
        ),

        .binaryTarget(
            name: "Libunibreak",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libunibreak.xcframework.zip",
            checksum: "940d9833cf4477d0a260d9f2b4066125bc0ff7bbc111ac3c90e774765b77a559"
        ),

        .binaryTarget(
            name: "Libfreetype",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libfreetype.xcframework.zip",
            checksum: "496ca62488530e14b1e4624d20ee2b237c0bd675cd70c19da578a5768302d02d"
        ),

        .binaryTarget(
            name: "Libfribidi",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libfribidi.xcframework.zip",
            checksum: "bc15e097b892f2f90424e4a27ba287070cc2f98a74a4da10e6d2481d15cf5ff9"
        ),

        .binaryTarget(
            name: "Libharfbuzz",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libharfbuzz.xcframework.zip",
            checksum: "aa8e0b9ca0387dac74e3e93c86e34d11982bb013b28022d0e6966a8427a35b2e"
        ),

        .binaryTarget(
            name: "Libass",
            url: "https://github.com/mpvkit/libass-build/releases/download/0.17.5/Libass.xcframework.zip",
            checksum: "3f4c576d2818ceb4544aa2a20e1f55846511c5e706fd19adc3ea9fd842270498"
        ),

        .binaryTarget(
            name: "Libsmbclient",
            url: "https://github.com/mpvkit/libsmbclient-build/releases/download/4.15.13-2512/Libsmbclient.xcframework.zip",
            checksum: "3a53375fab11bc888cc553664ea5dd902208d04f0cc21ec746302bf356246b6f"
        ),

        .binaryTarget(
            name: "Libplacebo",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libplacebo.xcframework.zip",
            checksum: "125bcc136736631f18b406e95d8458e8e8996a034129f18745e59536ddd9db81"
        ),

        .binaryTarget(
            name: "Libavcodec",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libavcodec.xcframework.zip",
            checksum: "a451e221efa3fd03f7b319a043c1a093bb1b59edb2edd25d160bc6b58a99116f"
        ),
        .binaryTarget(
            name: "Libavformat",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libavformat.xcframework.zip",
            checksum: "a8d66f7af572e62c9b4b35fcdd32de8e3a2a6087b80539f7c70f1afea3a11b38"
        ),
        .binaryTarget(
            name: "Libavfilter",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libavfilter.xcframework.zip",
            checksum: "45184bbbcc87145c9925d18e09b6fcf63b6339f16f3504bdf39fdd15b0d075c9"
        ),
        .binaryTarget(
            name: "Libavutil",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libavutil.xcframework.zip",
            checksum: "009c1514be48d37ab08459df683c0a40ccaddb37d226f37c76028711aca0c5b3"
        ),
        .binaryTarget(
            name: "Libswresample",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libswresample.xcframework.zip",
            checksum: "db363b20fa8d058ca53b3ecbcac1b1ae61322265004db27cc8ce8150672e8910"
        ),
        .binaryTarget(
            name: "Libswscale",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libswscale.xcframework.zip",
            checksum: "328f8b37d7d6a8689a77c042f872a8c618292d4a4edd90b367d56f40c56fba76"
        ),

        .binaryTarget(
            name: "Libmpv",
            url: "https://github.com/Caij/MPVKit/releases/download/0.42.0-audio.1/Libmpv.xcframework.zip",
            checksum: "53c6a2121bb969a04c6209afe5c8e24cdf9bbbd299f8d0d8f285beab63dd59f6"
        ),
        //AUTO_GENERATE_TARGETS_END//
    ]
)
