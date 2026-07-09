import 'package:flutter/material.dart';

class Responsive {
  Responsive._();

  static double width(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double height(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static bool isMobile(BuildContext context) =>
      width(context) < 600;

  static bool isTablet(BuildContext context) =>
      width(context) >= 600 && width(context) < 1024;

  static bool isDesktop(BuildContext context) =>
      width(context) >= 1024;

  static double fontSize(BuildContext context, double size) {
    final scale = width(context) / 390;
    return size * scale.clamp(0.85, 1.35);
  }

  static double padding(BuildContext context, double value) {
    final scale = width(context) / 390;
    return value * scale.clamp(0.85, 1.40);
  }

  static double iconSize(BuildContext context, double size) {
    final scale = width(context) / 390;
    return size * scale.clamp(0.85, 1.30);
  }

  static double radius(BuildContext context, double value) {
    final scale = width(context) / 390;
    return value * scale.clamp(0.85, 1.25);
  }
}