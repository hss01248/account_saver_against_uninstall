# account_saver_against_uninstall

Android 调试账号跨卸载持久化插件（基于 [AccountCacher](https://github.com/hss01248/accountCacher)）。  
非 Android 平台为 no-op；宿主工程可用 `flutter_keychain` 自行处理 iOS Keychain。

**pub.dev:** https://pub.dev/packages/account_saver_against_uninstall

## 要求

| 项 | 版本 |
| --- | --- |
| Flutter | `>=3.3.0`（已在 3.47 验证） |
| Dart | `>=3.0.0 <4.0.0` |
| flutter_keychain | `^3.0.1`（不再兼容 ^2，因 v1 Registrar 已移除） |

## 安装

```yaml
dependencies:
  account_saver_against_uninstall: ^1.0.0
```

Android 侧依赖 JitPack 上的 AccountCacher，请确保根工程 `repositories` 含：

```gradle
maven { url 'https://jitpack.io' }
```

## 用法

```dart
import 'package:account_saver_against_uninstall/account_saver_pigeon_generated.dart';

// 配置环境类型：dev / test / release
await IAccountSaver().init(1, 3, 0, true);

// 可选：初始化应用名
await IAccountSaver().initAppName('my_app');

// 选择账号（弹窗）
final account = await IAccountSaver().selectAccount(0, '62');
// account['account'], account['pw'], account['hostType']

// 保存账号
await IAccountSaver().saveAccount(0, '62', 'user@example.com', 'password');
```

仅 Android 会真正调用原生实现；其它平台上述方法会立即返回。

## 1.0.0 破坏性变更

- SDK / Flutter 约束升级到 Dart 3 + Flutter 3.3+
- `flutter_keychain` 从 `^2.x` 升到 `^3.0.1`
- Android：AGP 8、`namespace`、compileSdk 35、Java 17、minSdk 21

## 本地开发

源码可放在宿主 monorepo 旁的 `flutter-third-party/account_saver_against_uninstall`，需要时用 path 依赖；正式发布以 pub.dev 为准。

```shell
cd example
flutter pub get
flutter run
```

重新生成 Pigeon：

```shell
./run_pigeon.sh
```
