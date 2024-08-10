import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';

class AttorneyReviewsSection extends StatelessWidget {
  const AttorneyReviewsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomProfileCard(
      onTap: () {},
      title: 'Review',
      visibility: false,
      child: SizedBox(
        height: 200.h,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          shrinkWrap: true,
          itemCount: 2,
          itemBuilder: (context, index) => SizedBox(
            width: 318.w,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 2.w),
              child: const ReviewWidget(),
            ),
          ),
        ),
      ),
    );
  }
}
