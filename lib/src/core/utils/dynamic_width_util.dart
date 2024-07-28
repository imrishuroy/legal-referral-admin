import 'package:flutter/material.dart';

class DynamicWidthUtil {
  static double getPartitionWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= 600 && screenWidth <= 840) {
      return 0.45;
    } else {
      return 0.35;
    }
  }

  static double getDrawerWidth(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    if (screenWidth >= 600 && screenWidth <= 840) {
      return screenWidth * 0.67;
    } else {
      return screenWidth * 0.47;
    }
  }
}
