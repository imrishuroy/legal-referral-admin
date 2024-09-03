import 'package:flutter/material.dart';
import 'package:legal_referral_admin/src/core/common_widgets/svg_icon.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

List<NavigationRailDestination> navRailDestination = [
  const NavigationRailDestination(
    icon: Badge(
      offset: Offset(15, -10),
      backgroundColor: Color.fromRGBO(255, 100, 100, 1),
      label: Text('9+'),
      child: SvgIcon(
        icon: IconStringConstants.verification,
      ),
    ),
    selectedIcon: SvgIcon(
      icon: IconStringConstants.verification,
      iconColor: LegalReferralColors.blue100,
    ),
    label: Text('Verification'),
  ),
  const NavigationRailDestination(
    icon: SvgIcon(
      icon: IconStringConstants.attorneys,
    ),
    selectedIcon: SvgIcon(
      icon: IconStringConstants.attorneys,
      iconColor: LegalReferralColors.blue100,
    ),
    label: Text('Attorneys'),
  ),
  const NavigationRailDestination(
    icon: SvgIcon(
      icon: IconStringConstants.referrals,
    ),
    selectedIcon: SvgIcon(
      icon: IconStringConstants.referrals,
      iconColor: LegalReferralColors.blue100,
    ),
    label: Text('Referrals'),
  ),
  const NavigationRailDestination(
    icon: SvgIcon(
      icon: IconStringConstants.ads,
    ),
    selectedIcon: SvgIcon(
      icon: IconStringConstants.ads,
      iconColor: LegalReferralColors.blue100,
    ),
    label: Text('Ads'),
  ),
  const NavigationRailDestination(
    icon: SvgIcon(
      icon: IconStringConstants.faq,
    ),
    selectedIcon: SvgIcon(
      icon: IconStringConstants.faq,
      iconColor: LegalReferralColors.blue100,
    ),
    label: Text('FAQ'),
  ),
  const NavigationRailDestination(
    icon: SvgIcon(
      icon: IconStringConstants.users,
    ),
    selectedIcon: SvgIcon(
      icon: IconStringConstants.users,
      iconColor: LegalReferralColors.blue100,
    ),
    label: Text('Users'),
  ),
];
List<BottomNavigationBarItem> bottomNavBarItems = [
  const BottomNavigationBarItem(
    icon: Badge(
      offset: Offset(15, -10),
      backgroundColor: Color.fromRGBO(255, 100, 100, 1),
      label: Text('9+'),
      child: SvgIcon(
        icon: IconStringConstants.verification,
      ),
    ),
    activeIcon: SvgIcon(
      icon: IconStringConstants.verification,
      iconColor: LegalReferralColors.blue100,
    ),
    label: 'Verification',
  ),
  const BottomNavigationBarItem(
    icon: SvgIcon(
      icon: IconStringConstants.attorneys,
    ),
    activeIcon: SvgIcon(
      icon: IconStringConstants.attorneys,
      iconColor: LegalReferralColors.blue100,
    ),
    label: 'Attorneys',
  ),
  const BottomNavigationBarItem(
    icon: SvgIcon(
      icon: IconStringConstants.referrals,
    ),
    activeIcon: SvgIcon(
      icon: IconStringConstants.referrals,
      iconColor: LegalReferralColors.blue100,
    ),
    label: 'Referrals',
  ),
  const BottomNavigationBarItem(
    icon: SvgIcon(
      icon: IconStringConstants.ads,
    ),
    activeIcon: SvgIcon(
      icon: IconStringConstants.ads,
      iconColor: LegalReferralColors.blue100,
    ),
    label: 'Ads',
  ),
  const BottomNavigationBarItem(
    icon: SvgIcon(
      icon: IconStringConstants.faq,
    ),
    activeIcon: SvgIcon(
      icon: IconStringConstants.faq,
      iconColor: LegalReferralColors.blue100,
    ),
    label: 'FAQ',
  ),
  const BottomNavigationBarItem(
    icon: SvgIcon(
      icon: IconStringConstants.users,
    ),
    activeIcon: SvgIcon(
      icon: IconStringConstants.users,
      iconColor: LegalReferralColors.blue100,
    ),
    label: 'Users',
  ),
];
