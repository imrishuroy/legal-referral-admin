import 'package:legal_referral_admin/src/core/constants/icon_string_constants.dart';
import 'package:legal_referral_admin/src/core/nav/nav_item.dart';
import 'package:legal_referral_admin/src/core/nav/route_constants.dart';

List<NavItem> destinations = [
  NavItem(
    route: RouteConstants.verification,
    label: 'Verification',
    iconPath: IconStringConstants.verification,
  ),
  NavItem(
    route: RouteConstants.attorneys,
    label: 'Attorneys',
    iconPath: IconStringConstants.attorneys,
  ),
  NavItem(
    route: RouteConstants.referrals,
    label: 'Referrals',
    iconPath: IconStringConstants.referrals,
  ),
  NavItem(
    route: RouteConstants.ads,
    label: 'Ads',
    iconPath: IconStringConstants.ads,
  ),
  NavItem(
    route: RouteConstants.faq,
    label: 'FAQ',
    iconPath: IconStringConstants.faq,
  ),
];
