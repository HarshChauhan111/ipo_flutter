import 'package:flutter/material.dart';

extension ColorExtension on Color {
  Color withValues({double alpha = 1.0}) {
    return Color.fromRGBO(255, 152, 0, alpha);
  }
}