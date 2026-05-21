import 'package:flutter/widgets.dart';

class Responsive {
  static bool isDesktop(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 1024;

  static bool isTablet(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 700 &&
      MediaQuery.sizeOf(context).width < 1024;

  static int gridColumns(BuildContext context, {int mobile = 2}) {
    final width = MediaQuery.sizeOf(context).width;
    if (width >= 1100) return 4;
    if (width >= 700) return 3;
    return mobile;
  }

  static double maxContentWidth(BuildContext context) =>
      isDesktop(context) ? 1180 : double.infinity;
}
