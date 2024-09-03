// import 'package:flutter/material.dart';
// import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:legal_referral_admin/src/core/constants/constants.dart';

// class AdaptivePageLayout extends StatelessWidget {
//   const AdaptivePageLayout({
//     required this.onSelected,
//     this.selectedIndex,
//     super.key,
//     this.body,
//     this.secondaryBody,
//     this.bodyRatio,
//   });
//   final int? selectedIndex;
//   final double? bodyRatio;
//   final SlotLayout? body;
//   final SlotLayout? secondaryBody;
//   final Function(int) onSelected;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: AdaptiveLayout(
//         bodyRatio: bodyRatio,
//         primaryNavigation: SlotLayout(
//           config: <Breakpoint, SlotLayoutConfig>{
//             Breakpoints.large: SlotLayout.from(
//               key: const Key('Monitor'),
//               builder: (context) => Container(
//                 width: 104.w,
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color.fromRGBO(220, 238, 251, 1),
//                       Color.fromRGBO(180, 224, 255, 1),
//                     ],
//                     begin: Alignment.topCenter,
//                     end: Alignment.bottomCenter,
//                     stops: [0.0, 0.8],
//                   ),
//                 ),
//                 child: NavigationRail(
//                   backgroundColor: Colors.transparent,
//                   indicatorColor: const Color.fromRGBO(153, 208, 255, 0.41),
//                   indicatorShape: RoundedRectangleBorder(
//                     side: const BorderSide(
//                       color: Color.fromRGBO(176, 219, 255, 0.25),
//                     ),
//                     borderRadius: BorderRadius.circular(4),
//                   ),
//                   selectedIndex: selectedIndex,
//                   leading:
//                    SvgPicture.asset(IconStringConstants.legalReferralLogo),
//                   trailing: const CircleAvatar(
//                     backgroundImage:
//                         AssetImage(IconStringConstants.avatarPlaceholder),
//                   ),
//                   onDestinationSelected: onSelected,
//                   labelType: NavigationRailLabelType.all,

//                   // minExtendedWidth: 100.w,
//                   selectedLabelTextStyle: Theme.of(context)
//                       .textTheme
//                       .titleSmall
//                       ?.copyWith(color: LegalReferralColors.blue100),
//                   unselectedLabelTextStyle: Theme.of(context)
//                       .textTheme
//                       .titleSmall
//                       ?.copyWith(color: LegalReferralColors.darkGrey400),
//                   destinations: navRailDestination,
//                 ),
//               ),
//             ),
//           },
//         ),
//         bottomNavigation: SlotLayout(
//           config: <Breakpoint, SlotLayoutConfig>{
//             /// Bottom nav bar
//             Breakpoints.medium: SlotLayout.from(
//               key: const Key('Tablet'),
//               builder: (context) => Container(
//                 decoration: const BoxDecoration(
//                   gradient: LinearGradient(
//                     colors: [
//                       Color.fromRGBO(220, 238, 251, 1),
//                       Color.fromRGBO(180, 224, 255, 1),
//                     ],
//                     begin: Alignment.topLeft,
//                     end: Alignment.topRight,
//                     stops: [0.0, 0.8],
//                   ),
//                 ),
//                 child: BottomNavigationBar(
//                   elevation: 0,
//                   backgroundColor: Colors.transparent,
//                   onTap: onSelected,
//                   items: bottomNavBarItems,
//                   currentIndex: selectedIndex ?? 0,
//                   type: BottomNavigationBarType.fixed,
//                   selectedItemColor: LegalReferralColors.blue100,
//                   unselectedItemColor: LegalReferralColors.darkGrey400,
//                   showUnselectedLabels: true,
//                   selectedLabelStyle: Theme.of(context)
//                       .textTheme
//                       .titleSmall
//                       ?.copyWith(color: LegalReferralColors.blue100),
//                   unselectedLabelStyle: Theme.of(context)
//                       .textTheme
//                       .titleSmall
//                       ?.copyWith(color: LegalReferralColors.darkGrey400),
//                 ),
//               ),
//             ),
//           },
//         ),
//         body: body,
//         secondaryBody: secondaryBody,
//       ),
//     );
//   }
// }
