import 'package:aligned_dialog/aligned_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

class DrawerUtil {
  DrawerUtil._();
 static Future<dynamic> showDrawer({
    required Widget child,
    required BuildContext context,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    double drawerWidth;

    if (screenWidth >= 600 && screenWidth <= 840) {
      drawerWidth = screenWidth * 0.67;
    } else {
      drawerWidth = screenWidth * 0.47;
    }
    return showGlobalDrawer(
      duration: const Duration(milliseconds: 500),
      context: context,
      builder: (context) => Drawer(
        backgroundColor: LegalReferralColors.backgroundWhite255,
        shape: const RoundedRectangleBorder(),
        elevation: 0,
        width: drawerWidth,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 32.w, vertical: 24.h),
          child: SingleChildScrollView(
            child: child,
          ),
        ),
      ),
      direction: AxisDirection.right,
    );
  }
}
