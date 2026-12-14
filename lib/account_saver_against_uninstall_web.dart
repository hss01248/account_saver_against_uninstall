import 'package:flutter_web_plugins/flutter_web_plugins.dart';
import 'package:web/web.dart' as web;

import 'account_saver_against_uninstall_platform_interface.dart';

/// A web implementation of the AccountSaverAgainstUninstallPlatform.
class AccountSaverAgainstUninstallWeb
    extends AccountSaverAgainstUninstallPlatform {
  /// Constructs a AccountSaverAgainstUninstallWeb
  AccountSaverAgainstUninstallWeb();

  static void registerWith(Registrar registrar) {
    AccountSaverAgainstUninstallPlatform.instance =
        AccountSaverAgainstUninstallWeb();
  }

  @override
  Future<String?> getPlatformVersion() async {
    return web.window.navigator.userAgent;
  }
}
