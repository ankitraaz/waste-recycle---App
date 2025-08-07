import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class AppWidget {
  static TextStyle headlinetextstyle(double size) {
    return TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.bold,
      fontSize: size,
    );
  }

  static TextStyle normaltextstyle(double size) {
    return TextStyle(
      color: Colors.black,
      fontWeight: FontWeight.w500,
      fontSize: size,
    );
  }

  static TextStyle whitetextstyle(double size) {
    return TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
      fontSize: size,
    );
  }

  static TextStyle greentextstyle(double size) {
    return TextStyle(
      color: Colors.green,
      fontWeight: FontWeight.bold,
      fontSize: size,
    );
  }
}
