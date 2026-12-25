**English | [简体中文](Readme_zh.md)**

<h1 align="center"><a href="" target="_blank" rel="noopener noreferrer"><img width="250" src="https://www.swarmcloud.net/img/logo.png" alt="logo"></a></h1>
<h4 align="center">Live/VOD P2P Engine for Flutter</h4>
<p align="center">
<a href="https://pub.dartlang.org/packages/flutter_p2p_engine"><img src="https://img.shields.io/pub/v/flutter_p2p_engine.svg" alt="pub"></a>
</p>

## Features
- Support iOS, macOS and Android platform
- Support live and VOD streams over HLS protocol and MPEG-Dash(Android only)
- Support encrypted HLS stream
- Support cache to avoid repeating the download of TS file
- Very easy to integrate with an existing flutter project
- Support any flutter player
- Highly configurable
- Use IP database to group up peers by ISP and regions

## Usage

### iOS and macOS requirements

This plugin uses Swift Package Manager (SPM) exclusively on Apple platforms.
Flutter resolves SwarmCloudKit through the plugin's [Package.swift](darwin/flutter_p2p_engine/Package.swift).
You don't need to add the SDK in Xcode or run `pod install` for this plugin.

| Requirement | Minimum version |
| --- | --- |
| Flutter | 3.41.0 |
| Dart | 3.11.0 (Dart 3.x) |
| iOS deployment target | 15.0 |
| macOS deployment target | 12.0 |

### Set up a new app

1. In Xcode, select **Runner → General → Minimum Deployments** for each platform
   you ship. Set the deployment target to at least the version above. Check any
   extensions or test targets that link the plugin as well.
2. Merge the following entries into your app's `pubspec.yaml`. This example
   assumes the app and the plugin checkout are sibling directories. Adjust
   `path` to point to the plugin root. The bundled [example](example/pubspec.yaml)
   uses `path: ../`.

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

   Flutter 3.41–3.43 requires explicit opt-in. Flutter 3.44+ enables SPM by
   default. If you previously disabled it globally, run
   `flutter config --enable-swift-package-manager`.
3. From the app root, run `flutter pub get`, then `flutter run -d <device-id>`.
   Use `flutter devices` to find the ID. The first build integrates SPM into
   Runner and downloads the native SDK. Commit the Xcode project and scheme
   changes along with the app's `Package.resolved` files. These lock the
   SwarmCloudKit revision selected from `main` for reproducible builds.

### Upgrade from CocoaPods

1. Commit your current native project settings. Update the plugin dependency
   to a revision that contains `darwin/flutter_p2p_engine/Package.swift`.
   Apply the SDK constraints, deployment targets and SPM setting above.
2. Remove any manual SwarmCloudKit integration from your Podfile or Xcode
   target, including separately embedded XCFrameworks. Flutter handles the SDK
   through the plugin. Keep CocoaPods in place if other dependencies require it.
3. Run `flutter clean`, `flutter pub get` and `flutter run` for each supported
   Apple platform. In Xcode, check that Runner depends on
   `FlutterGeneratedPluginSwiftPackage`. For custom schemes, follow
   [Flutter's SPM migration guide](https://docs.flutter.dev/packages-and-plugins/swift-package-manager/for-app-developers).
4. **Only if all dependencies support SPM**, migrate any custom Podfile logic
   you still need. Run `pod deintegrate` inside each platform directory that
   used CocoaPods (`ios/` or `macos/`). Remove its `Podfile`, `Podfile.lock`,
   `Pods/` and `.symlinks/` if present. Remove leftover Pods references from
   the workspace and `Flutter/*.xcconfig`, keeping Flutter's own includes.
   Repeat step 3 to verify the app builds without CocoaPods.

### Verify playback

The Dart API is unchanged. Call `FlutterP2pEngine.init()` once, check
`await FlutterP2pEngine.getSDKVersion()`, then pass the result of
`await FlutterP2pEngine.parseStreamURL(url)` to your player, falling back to
the original URL if the result is null. See the [example app](example/lib/main.dart)
for playback and transfer statistics, or read the [integration guide](https://www.swarmcloud.net/flutter?utm_source=github).

## Request Token
See [here](https://www.swarmcloud.net/guides/getting-started#for-mobile-app-integration?utm_source=github)

## Dashboard
Register your AppId at [dashboard](https://dash.swarmcloud.net?source=github), where you can view p2p-related information.

## Issue & Feature Request
- If you found a bug, open an issue.
- If you have a feature request, open an issue.

## Related Projects
- [hlsjs-p2p-engine](https://github.com/cdnbye/hlsjs-p2p-engine) - Web Video Delivery Technology with No Plugins.
- [ios-p2p-engine](https://github.com/cdnbye/ios-p2p-engine) -  iOS Video P2P Engine for Any Player.
- [android-p2p-engine](https://github.com/cdnbye/android-p2p-engine) -  iOS Video P2P Engine for Any Player.
- [react-native-swarmcloud](https://github.com/swarm-cloud/react-native-swarmcloud) -  Official React Native bindings for SwarmCloud's P2P SDKs.

## FAQ
We have collected some [frequently asked questions](https://www.swarmcloud.net/faq?utm_source=github). Before reporting an issue, please search if the FAQ has the answer to your problem.

## Contact Us
Email：service@cdnbye.com
<br>
Telegram: @cdnbye
<br>
Skype: live:86755838
