import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/drawer_util.dart';
import 'package:legal_referral_admin/src/features/admin_users/presentation/widgets/add_admin_dialog.dart';
import 'package:legal_referral_admin/src/features/admin_users/presentation/widgets/user_list.dart';
import 'package:legal_referral_admin/src/features/admin_users/presentation/widgets/user_setting.dart';

class UsersPage extends StatelessWidget {
  const UsersPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'usersPage';
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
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
      body: const Row(
        children: [
          UserList(),
          UserSetting(),
        ],
      ),
    );
  }
}
