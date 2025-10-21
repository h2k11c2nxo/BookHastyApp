import 'package:injectable/injectable.dart';
import 'package:package_info_plus/package_info_plus.dart';

@lazySingleton
class AppUtils {
  PackageInfo? _packageInfo;

  String get appName => _packageInfo?.appName ?? 'DriverPlus';
  String get applicationId => _packageInfo?.packageName ?? '';
  String get versionCode => _packageInfo?.buildNumber ?? '';
  String get versionName => _packageInfo?.version ?? '1.0';

  Future<void> init() async {
    _packageInfo = await PackageInfo.fromPlatform();
  }
}
