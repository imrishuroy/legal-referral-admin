import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/common_widgets.dart';

class AddAdminDialog extends StatefulWidget {
  const AddAdminDialog({super.key});

  @override
  State<AddAdminDialog> createState() => _AddAdminDialogState();
}

class _AddAdminDialogState extends State<AddAdminDialog> {
  // bool lawyersAccess = false;
  // bool referralAccess = false;
  // bool adsAccess = false;
  // bool superAdminAccess = false;
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _emailId = TextEditingController();
  final _designation = TextEditingController();
  final _username = TextEditingController();
  final _password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    // final screenWidth = MediaQuery.of(context).size.width;
    // double drawerWidth;

    // if (screenWidth >= 600 && screenWidth <= 840) {
    //   drawerWidth = screenWidth * 0.67;
    // } else {
    //   drawerWidth = screenWidth * 0.47;
    // }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Add Admin',
              style: textTheme.displaySmall,
            ),
            IconButton(
              icon: const Icon(Icons.close),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
        SizedBox(height: 12.h),
        Text(
          'Personal Details',
          style: textTheme.headlineSmall,
        ),
        SizedBox(height: 12.h),
        CustomTextField(
          style: textTheme.bodyLarge,
          controller: _firstName,
          hintText: 'First name',
          labelText: 'First name',
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          style: textTheme.bodyLarge,
          controller: _lastName,
          hintText: 'Last name',
          labelText: 'Last name',
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          keyboardType: TextInputType.emailAddress,
          style: textTheme.bodyLarge,
          controller: _emailId,
          hintText: 'Email Id',
          labelText: 'Email Id',
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          style: textTheme.bodyLarge,
          controller: _designation,
          hintText: 'Designation',
          labelText: 'Administrator',
        ),
        const SizedBox(height: 16),
        Text(
          'Select access',
          style: textTheme.bodyLarge,
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 22.h,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: List.generate(
              4,
              (int index) => listTile[index],
            ),
          ),
        ),
        SizedBox(height: 24.h),
        Text(
          'Login Credentials',
          style: textTheme.headlineSmall,
        ),
        SizedBox(height: 12.h),
        CustomTextField(
          style: textTheme.bodyLarge,
          controller: _username,
          hintText: 'User name',
          labelText: 'User name',
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          obscureText: true,
          style: textTheme.bodyLarge,
          controller: _password,
          hintText: 'Password',
          labelText: 'Password',
        ),
        SizedBox(height: 16.h),
        CustomTextField(
          style: textTheme.bodyLarge,
          controller: _firstName,
          hintText: 'Re-Enter Password',
          labelText: 'Re-Enter Password',
        ),
        SizedBox(height: 23.h),
        CustomElevatedButton(
          onTap: () {},
          text: 'Add User',
        ),
      ],
    );
  }
}

List<CustomCheckboxListTile> listTile = [
  const CustomCheckboxListTile(
    title: 'Lawyers',
    value: true,
  ),
  const CustomCheckboxListTile(
    title: 'Referral',
    value: true,
  ),
  const CustomCheckboxListTile(
    title: 'Ads',
    value: false,
  ),
  const CustomCheckboxListTile(
    title: 'Super admin',
    value: true,
  ),
];

class CustomCheckboxListTile extends StatelessWidget {
  const CustomCheckboxListTile({
    required this.value,
    required this.title,
    super.key,
    this.onChanged,
  });

  final bool value;
  final String title;
  final Function(bool?)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: value,
          onChanged: onChanged,
        ),
        Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        SizedBox(width: 16.w),
      ],
    );
  }
}
