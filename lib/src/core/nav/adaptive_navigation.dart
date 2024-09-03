import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/nav/nav_item.dart';

class AdaptiveNavigation extends StatelessWidget {
  const AdaptiveNavigation({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.child,
    super.key,
  });
  final List<NavItem> destinations;
  final int selectedIndex;
  final Function(int) onSelected;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 600) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  backgroundColor: Colors.transparent,
                  indicatorColor: const Color.fromRGBO(153, 208, 255, 0.41),
                  indicatorShape: RoundedRectangleBorder(
                    side: const BorderSide(
                      color: Color.fromRGBO(176, 219, 255, 0.25),
                    ),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  labelType: NavigationRailLabelType.all,
                  selectedLabelTextStyle: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: LegalReferralColors.blue100),
                  unselectedLabelTextStyle: Theme.of(context)
                      .textTheme
                      .titleSmall
                      ?.copyWith(color: LegalReferralColors.darkGrey400),
                  // extended: constraints.maxWidth >= 800,
                  // extended: false,
                  minExtendedWidth: 104.w,
                  leading: SizedBox(
                    height: 70,
                    width: 70,
                    child: SvgPicture.asset(
                      IconStringConstants.legalReferralLogo,
                    ),
                  ),
                  minWidth: 104.w,
                  destinations: destinations
                      .map(
                        (item) => NavigationRailDestination(
                          icon: SvgPicture.asset(
                            item.iconPath,
                            colorFilter:
                                selectedIndex == destinations.indexOf(item)
                                    ? const ColorFilter.mode(
                                        LegalReferralColors.blue100,
                                        BlendMode.srcIn,
                                      )
                                    : null,
                          ),
                          label: Text(item.label),
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          indicatorShape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      )
                      .toList(),
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onSelected,
                ),
                Expanded(
                  child: child,
                ),
              ],
            ),
          );
        }
        return Scaffold(
          bottomNavigationBar: NavigationBar(
            destinations: destinations
                .map(
                  (item) => NavigationDestination(
                    icon: SvgPicture.asset(
                      item.iconPath,
                      colorFilter: selectedIndex == destinations.indexOf(item)
                          ? const ColorFilter.mode(
                              LegalReferralColors.blue100,
                              BlendMode.srcIn,
                            )
                          : null,
                    ),
                    label: item.label,
                  ),
                )
                .toList(),
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelected,
          ),
          body: child,
        );
      },
    );
  }
}
