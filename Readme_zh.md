**[English](README.md) | 简体中文**

<h1 align="center"><a href="" target="_blank" rel="noopener noreferrer"><img width="250" src="https://www.cdnbye.com/logo.png" alt="logo"></a></h1>
<h4 align="center">Flutter视频/直播APP省流量&加速神器.</h4>
<p align="center">
<a href="https://pub.dartlang.org/packages/flutter_p2p_engine"><img src="https://img.shields.io/pub/v/flutter_p2p_engine.svg" alt="pub"></a>
</p>

该插件的优势如下：
- 支持 iOS、macOS 和安卓平台，可与[Web端插件](https://gitee.com/cdnbye/hlsjs-p2p-engine)P2P互通
- 支持基于HLS流媒体协议(m3u8)的直播和点播场景
- 支持加密HLS传输
- 支持ts文件缓存从而避免重复下载
- 几行代码即可在现有Flutter项目中快速集成
- 支持任何Flutter播放器
- 通过预加载形式实现P2P加速，完全不影响用户的播放体验
- 高可配置化，用户可以根据特定的使用环境调整各个参数
- 通过有效的调度策略来保证用户的播放体验以及p2p分享率
- Tracker服务器根据访问IP的ISP、地域等进行智能调度

## 使用方法

### iOS 和 macOS 最低要求

本插件在 Apple 平台仅支持 Swift Package Manager（SPM）。Flutter 根据插件的
[Package.swift](darwin/flutter_p2p_engine/Package.swift) 自动引入 SwarmCloudKit。
无需在 Xcode 里手动添加 SDK，也无需为本插件执行 `pod install`。

| 环境 | 最低版本 |
| --- | --- |
| Flutter | 3.41.0 |
| Dart | 3.11.0（限 Dart 3.x） |
| iOS 部署版本 | 15.0 |
| macOS 部署版本 | 12.0 |

### 新项目接入

1. 在 Xcode 中选择 **Runner → General → Minimum Deployments**，将应用支持的各平台最低部署版本设为上表所列版本或更高。若扩展或测试 target 也链接本插件，请同步检查其部署版本。
2. 将以下配置合并到应用的 `pubspec.yaml` 中。示例假设应用和插件仓库位于同一父目录，请按实际位置调整 `path`，使其指向插件根目录。仓库内的 [example](example/pubspec.yaml) 使用 `path: ../`。

   ```yaml
   environment:
     sdk: ^3.11.0
     flutter: '>=3.41.0'

   dependencies:
     flutter:
       sdk: flutter
     flutter_p2p_engine:
       path: ../flutter_p2p_engine

   flutter:
     config:
       enable-swift-package-manager: true
   ```

   Flutter 3.41～3.43 需要显式启用 SPM，3.44 起默认启用。如果之前全局关闭过 SPM，执行 `flutter config --enable-swift-package-manager` 重新启用。
3. 在应用根目录运行 `flutter pub get`，再用 `flutter devices` 查看设备 ID，执行 `flutter run -d <设备ID>`。首次构建时，Flutter 会为 Runner 接入 SPM 并下载原生 SDK。请提交 Xcode 工程、Scheme 的改动和应用生成的 `Package.resolved` 文件，锁定从 SwarmCloudKit 的 `main` 分支解析到的提交，确保团队和 CI 使用相同版本。

### 从 CocoaPods 旧版升级

1. 先提交当前原生工程配置。将插件依赖更新到包含 `darwin/flutter_p2p_engine/Package.swift` 的版本，再按上文更新 SDK 约束、最低部署版本和 SPM 配置。
2. 如果曾在 Podfile 或 Xcode target 中手动引入 SwarmCloudKit，请移除相应依赖和单独嵌入的 XCFramework，交由插件统一引入。如果其他依赖仍需要 CocoaPods，请保留应用的 CocoaPods 集成。
3. 在应用根目录依次执行 `flutter clean`、`flutter pub get`，再对每个支持的 Apple 平台执行 `flutter run`。在 Xcode 中确认 Runner 的目标依赖包含 `FlutterGeneratedPluginSwiftPackage`。自定义 Scheme 的配置可参考 [Flutter 官方 SPM 迁移指南](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers)。
4. **仅当所有依赖都支持 SPM 时**，先迁移 Podfile 里仍需保留的自定义逻辑，再分别进入用过 CocoaPods 的 `ios/` 或 `macos/` 目录执行 `pod deintegrate`。删除该目录中的 `Podfile`、`Podfile.lock`、`Pods/` 和 `.symlinks/`（如有）。清理工作区和 `Flutter/*.xcconfig` 中残留的 Pods 引用，保留 Flutter 自身的配置引用。重复第 3 步，验证应用能独立使用 SPM 构建。

### 验证播放

Dart API 用法不变。调用一次 `FlutterP2pEngine.init()` 完成初始化，用
`await FlutterP2pEngine.getSDKVersion()` 确认 SDK 版本，再把
`await FlutterP2pEngine.parseStreamURL(url)` 的返回值交给播放器。若返回 `null`，使用原始地址。
播放和流量统计的完整用法见[示例代码](example/lib/main.dart)和[接入文档](https://www.cdnbye.com/cn/flutter/usage.html)。

## 获取Token
参考[如何获取token](https://www.cdnbye.com/cn/bindings.html#%E7%BB%91%E5%AE%9A-app-id-%E5%B9%B6%E8%8E%B7%E5%8F%96token)

## 控制台
登录 [dashboard](https://dash.swarmcloud.net) 并绑定 APPId, 即可查看P2P效果、在线人数等信息。

## 反馈及意见
当你遇到任何问题时，可以通过在 GitHub 的 repo 提交 issues 来反馈问题，请尽可能的描述清楚遇到的问题，如果有错误信息也一同附带，并且在 Labels 中指明类型为 bug 或者其他。

## 相关项目
- [hlsjs-p2p-engine](https://gitee.com/cdnbye/hlsjs-p2p-engine) - 目前最好的Web端P2P流媒体方案。
- [android-p2p-engine](https://gitee.com/cdnbye/android-p2p-engine) - 安卓端P2P流媒体加速引擎。
- [ios-p2p-engine](https://gitee.com/cdnbye/ios-p2p-engine) - iOS端P2P流媒体加速引擎。

## FAQ
我们收集了一些[常见问题](https://www.cdnbye.com/faq.html)。在报告issue之前请先查看一下。

## 联系我们
邮箱：service@cdnbye.com
