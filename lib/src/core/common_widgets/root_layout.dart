// import 'package:flutter/material.dart';
// import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
// import 'package:go_router/go_router.dart';
// import 'package:legal_referral_admin/src/core/common_widgets/common_widgets.dart';

// class RootLayout extends StatelessWidget {
//   RootLayout({
//     this.currentIndex,
//     super.key,
//     this.body,
//     this.secondaryBody,
//     this.bodyRatio,
//   });
//   final double? bodyRatio;
//   final int? currentIndex;
//   final SlotLayout? body;
//   final SlotLayout? secondaryBody;
//   final List<String> routes = [
//     '/verification',
//     '/attorneys',
//     '/referrals',
//     '/ads',
//     '/faq',
//     '/users',
//   ];
//   @override
//   Widget build(BuildContext context) {
//     void onSelected(int index) {
//       if (index >= 0 && index < routes.length) {
//         context.go(routes[index]);
//       }
//     }

//     return AdaptivePageLayout(
//       bodyRatio: bodyRatio,
//       selectedIndex: currentIndex,
//       onSelected: onSelected,
//       body: body,
//       secondaryBody: secondaryBody,
//     );
//   }
// }
