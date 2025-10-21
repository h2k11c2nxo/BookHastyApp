import 'dart:convert';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@module
abstract class RegisterModule {
  @preResolve
  // Không được sửa dòng Order này nếu không hiểu!
  // ignore: invalid_annotation_target
  @Order(-4)
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();
}

enum StorageKeys {
  accessToken,
  keyRefreshToken,
  keyIdToken,
  keyFirstLoginChallenge,
  keyIdentifier,
  keyDeviceToken,
  onBoarding,
}

@LazySingleton(order: -3)
class AppPreferences {
  final SharedPreferences _preference;

  AppPreferences(this._preference);

  T? get<T>(StorageKeys key) {
    return _preference.get(key.name) as T?;
  }

  void set<T>(StorageKeys key, T value) {
    if (value is String) {
      _preference.setString(key.name, value);
    } else if (value is int) {
      _preference.setInt(key.name, value);
    } else if (value is double) {
      _preference.setDouble(key.name, value);
    } else if (value is bool) {
      _preference.setBool(key.name, value);
    }
  }

  void invoke(StorageKeys key) {
    _preference.remove(key.name);
  }

  String? getString(String key) {
    String? value = _preference.getString(key);
    if (value?.isEmpty == true) value = null;
    return value;
  }
}
