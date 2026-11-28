## 0.2.0

* iOS: added Swift Package Manager support. The plugin now ships a `Package.swift`
  and links the prebuilt `WalletCore` / `WalletCoreSwiftProtobuf` xcframeworks as binary targets.
  CocoaPods is still supported via the podspec.
* iOS: restructured the plugin to the Flutter SPM layout
  (`ios/flutter_trust_wallet_core/Sources/...`, frameworks moved to `ios/flutter_trust_wallet_core/Frameworks/`).
* iOS: removed the Objective-C wrapper; the Swift plugin class is now `FlutterTrustWalletCorePlugin`
  (previously `SwiftFlutterTrustWalletCorePlugin`).
* iOS: minimum deployment target raised to 15.0.
* Minimum Flutter version raised to 3.24.0.
* Fixed analyzer warnings and tuned lint rules for the FFI bindings.

## 0.0.1

* TODO: Describe initial release.
