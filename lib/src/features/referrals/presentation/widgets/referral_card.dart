import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/referrals/domain/domain.dart';

class ReferralCard extends StatefulWidget {
  const ReferralCard({
    required this.onTap,
    super.key,
    this.project,
    this.showTitle = true,
  });

  final Project? project;
  final bool showTitle;
  final VoidCallback onTap;

  @override
  ReferralCardState createState() => ReferralCardState();
}

class ReferralCardState extends State<ReferralCard> {
  @override
  Widget build(BuildContext context) {
    return ListTile(
      hoverColor: Colors.blue.shade100.withOpacity(0.5),
      onTap: widget.onTap,
      title: widget.showTitle
          ? Text(
              widget.project?.title ?? '',
              style: Theme.of(context).textTheme.headlineSmall,
            )
          : null,
      subtitle: Padding(
        padding: EdgeInsets.symmetric(vertical: 8.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                HorizontalIconText(
                  icon: IconStringConstants.location,
                  title: widget.project?.practiceLocation,
                ),
                HorizontalIconText(
                  icon: IconStringConstants.calender,
                  title: DateTimeUtil.formatReferralDate(
                    widget.project?.createdAt,
                  ),
                ),
              ],
            ),
            SizedBox(height: 4.h),
            HorizontalIconText(
              icon: IconStringConstants.bag,
              title: widget.project?.practiceArea ?? '',
            ),
          ],
        ),
      ),
    );
  }
}
