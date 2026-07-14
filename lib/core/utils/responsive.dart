import 'package:flutter/widgets.dart';

class Responsive {
  static bool isSmallWidth(BuildContext context) => MediaQuery.of(context).size.width < 360;
  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 600;
  static bool isTablet(BuildContext context) => MediaQuery.of(context).size.width >= 600 && MediaQuery.of(context).size.width < 1024;
  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1024;

  static double horizontalPadding(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return 12;
    if (width < 600) return 20;
    if (width < 1024) return 28;
    return 36;
  }

  static double verticalPadding(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    if (height < 640) return 12;
    if (height < 800) return 16;
    return 24;
  }

  static double scaleFont(BuildContext context, double base) {
    final width = MediaQuery.of(context).size.width;
    if (width < 360) return base * 0.9;
    if (width < 600) return base;
    if (width < 1024) return base * 1.05;
    return base * 1.1;
  }
}
