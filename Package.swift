// swift-tools-version:5.9
import PackageDescription

// NoCompile 客户端 SDK：接入 App 工程的进程内客户端，以预编译的 xcframework 分发（只应在 Debug 配置链接）。
// Mac 端的 NoCompile.app 与命令行工具请从 Releases 下载安装包。
// 本文件由发布脚本生成，版本与校验和随每次发布更新。
let package = Package(
    name: "NoCompile",
    platforms: [
        .macOS(.v12),
        .iOS(.v15),
        .tvOS(.v15),
    ],
    products: [
        .library(name: "NoCompile", targets: ["NoCompile"]),
    ],
    targets: [
        .binaryTarget(
            name: "NoCompile",
            url: "https://github.com/wangwanjie/NoCompile/releases/download/v0.2.21/NoCompile.xcframework.zip",
            checksum: "f154ddabb73d5f66397ad9b8da8f649759258a8525a24d5dbcf618f44e7fb628"
        ),
    ]
)
