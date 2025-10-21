import 'package:advance/core/stream/app_message_type.dart';

class AppMessage {
  final String? icon;
  final String? title;
  final String? content;

  final AppMessageType messageType;

  AppMessage(
    this.title,
    this.content, {
    this.messageType = AppMessageType.success,
    this.icon,
  });

  AppMessage.success({this.title, this.content, this.icon})
    : messageType = AppMessageType.success;

  AppMessage.error({this.title, this.icon, this.content})
    : messageType = AppMessageType.error;

  AppMessage.errorCustom({this.title, this.icon, this.content})
    : messageType = AppMessageType.errorCustom;
}
