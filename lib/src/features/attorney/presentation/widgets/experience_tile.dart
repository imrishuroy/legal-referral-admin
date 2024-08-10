import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

class ExperienceTile extends StatelessWidget {
  const ExperienceTile({
    required this.attorneyExperience,
    this.onTapEdit,
    super.key,
  });

  final AttorneyExperience? attorneyExperience;
  final VoidCallback? onTapEdit;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomAvatar(
          radius: 24.r,
          imageUrl: attorneyExperience?.firm?.logoUrl,
        ),
        SizedBox(
          width: 12.w,
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                attorneyExperience?.experience?.title ?? '',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              Text(
                attorneyExperience?.experience?.practiceArea ?? '',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                attorneyExperience?.experience?.startDate != null
                    ? DateTimeUtil.formatDateRange(
                        attorneyExperience!.experience!.startDate!,
                        attorneyExperience?.experience?.endDate,
                      )
                    : '',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: LegalReferralColors.textGrey500,
                    ),
              ),
              Text(
                attorneyExperience?.firm?.location ?? '',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: LegalReferralColors.textGrey500,
                    ),
              ),
              SizedBox(
                height: 12.h,
              ),
              Text(
                attorneyExperience?.experience?.description ?? '',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              SizedBox(
                height: 12.h,
              ),
              Text(
                'Skills: ${attorneyExperience?.experience?.skills.join(', ')}',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ],
          ),
        ),
        if (onTapEdit != null)
          CustomIconButton(
            onTap: onTapEdit!,
            icon: SizedBox(
              height: 24.h,
              width: 24.w,
              child: SvgPicture.asset(IconStringConstants.editIcon),
            ),
          ),
      ],
    );
  }
}
