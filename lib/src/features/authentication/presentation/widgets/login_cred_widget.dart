import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/common_widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';

class LoginCredWidget extends StatefulWidget {
  const LoginCredWidget({
    super.key,
  });

  @override
  State<LoginCredWidget> createState() => _LoginCredWidgetState();
}

class _LoginCredWidgetState extends State<LoginCredWidget> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 108.w),
        padding: EdgeInsets.all(40.h),
        decoration: BoxDecoration(
          color: LegalReferralColors.backgroundWhite255,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: LegalReferralColors.lightGreyShade10,
          ),
          boxShadow: const [
            BoxShadow(
              color: LegalReferralColors.lightGreyShade10,
              offset: Offset(0, 5),
              blurRadius: 11,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Log In',
              style: textTheme.displaySmall,
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              keyboardType: TextInputType.emailAddress,
              style: textTheme.bodyLarge,
              controller: _emailController,
              hintText: 'Your name or Email',
              labelText: 'Your name or Email',
            ),
            SizedBox(height: 16.h),
            CustomTextField(
              obscureText: true,
              style: textTheme.bodyLarge,
              controller: _passwordController,
              hintText: 'Password',
              labelText: 'Password',
            ),
            SizedBox(height: 8.h),
            Align(
              alignment: Alignment.centerRight,
              child: CustomTextButton(
                style: textTheme.bodyLarge?.copyWith(
                  color: LegalReferralColors.darkGrey400,
                ),
                text: 'Forgot Password',
                onPressed: () {},
              ),
            ),
            SizedBox(height: 24.h),
            CustomElevatedButton(
              text: 'Login',
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
