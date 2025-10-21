import 'package:flutter/animation.dart';

class SuccessArgs {
  final String title;
  final String description;
  final String titleButton;
  final VoidCallback onPress;

  SuccessArgs({required this.title, required this.description, required this.titleButton, required this.onPress});
}
