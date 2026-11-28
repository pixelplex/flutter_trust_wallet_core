# flutter_trust_wallet_core

A Flutter plugin for trust wallet core

This project is a dart api mapping for trust wallet core, It contain all api for wallet_core, and it contain my custom build wallet_core lib for android and iOS

#why use custom?
1: solved function lookup failed for android
2: add bitcoin testnet support for test purpose

#for the included libs, what code changed compare to official repo?
check [https://github.com/weishirongzhen/wallet-core](https://github.com/weishirongzhen/wallet-core) fork from official repo and change some code.

## iOS integration

On iOS the plugin supports both **Swift Package Manager** (Flutter 3.24+, enabled by default in recent Flutter versions)
and **CocoaPods**. Both use the same prebuilt xcframeworks:

- SPM: `ios/flutter_trust_wallet_core/Package.swift` (frameworks are linked as `binaryTarget`s)
- CocoaPods: `ios/flutter_trust_wallet_core.podspec` (frameworks are linked as `vendored_frameworks`)

The `WalletCore` binaries are stored in **Git LFS**. Make sure Git LFS is installed and run `git lfs pull`
(also in CI and when using this repository as a git submodule), otherwise the xcframeworks will contain
LFS pointer files and the iOS build will fail.

## Replacing the native libraries

If you want to use your own build, follow the official build steps, then replace the files:

- Android: put `trustwalletcore.aar` into `android/libs/`
- iOS: put `WalletCore.xcframework` and `WalletCoreSwiftProtobuf.xcframework` into `ios/flutter_trust_wallet_core/Frameworks/`

The file names must stay the same, because they are referenced by `Package.swift` and the podspec:

```
android/
└── libs/
    └── trustwalletcore.aar
ios/
├── flutter_trust_wallet_core.podspec
└── flutter_trust_wallet_core/
    ├── Package.swift
    ├── Frameworks/
    │   ├── WalletCore.xcframework
    │   └── WalletCoreSwiftProtobuf.xcframework
    └── Sources/flutter_trust_wallet_core/
```

Then you are ready to run.


