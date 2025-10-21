import 'dart:async';
import 'package:advance/core/stream/app_message.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class GlobalEvent {
  final _isTokenExpiredController = StreamController<bool>.broadcast();
  final _messageController = StreamController<AppMessage>.broadcast();

  Stream<bool> get isTokenExpiredStream => _isTokenExpiredController.stream;

  Stream<AppMessage> get messageStream => _messageController.stream;

  void onTokenExpired(bool isExpired) =>
      _isTokenExpiredController.add(isExpired);
  void onMessageReceived(AppMessage message) => _messageController.add(message);
}
