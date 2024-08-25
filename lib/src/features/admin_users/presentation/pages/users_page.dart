import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/drawer_util.dart';
import 'package:legal_referral_admin/src/features/admin_users/presentation/widgets/add_admin_dialog.dart';
import 'package:legal_referral_admin/src/features/admin_users/presentation/widgets/user_setting.dart';
import 'package:legal_referral_admin/src/features/admin_users/presentation/widgets/user_tile.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'usersPage';
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return RootLayout(
      bodyRatio: 0.35,
      currentIndex: currentIndex,
      body: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.small: SlotLayout.from(
            key: const Key('Mobile'),
            builder: (context) => const Center(
              child: Text('Layout Not supported!'),
            ),
          ),
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => Scaffold(
              backgroundColor: LegalReferralColors.backgroundWhite255,
              appBar: AppBar(
                title: Text(
                  'Users',
                  style: textTheme.displaySmall,
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: SvgButton(
                      height: 24.h,
                      width: 24.w,
                      imagePath: IconStringConstants.addIcon,
                      onPressed: () => DrawerUtil.showDrawer(
                        child: const AddAdminDialog(),
                        context: context,
                      ),
                      color: LegalReferralColors.blue100,
                    ),
                  ),
                ],
              ),
              body: const UserTile(),
            ),
          ),
        },
      ),
      secondaryBody: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => Scaffold(
              backgroundColor: LegalReferralColors.dustyWhite,
              appBar: AppBar(
                backgroundColor: LegalReferralColors.dustyWhite,
                title: Text(
                  'Settings',
                  style: textTheme.displaySmall,
                ),
              ),
              body: const UserSetting(),
            ),
          ),
        },
      ),
    );
  }
}
