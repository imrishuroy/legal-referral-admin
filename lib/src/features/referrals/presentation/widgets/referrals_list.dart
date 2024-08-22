import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/referrals/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class ReferralsList extends StatefulWidget {
  const ReferralsList({
    required this.referralsBloc,
    super.key,
  });

  final ReferralsBloc referralsBloc;

  @override
  State<ReferralsList> createState() => _ReferralsListState();
}

class _ReferralsListState extends State<ReferralsList> {
  @override
  void initState() {
    widget.referralsBloc.add(
      const ReferralsFetched(
        referralsType: ReferralsType.all,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReferralsBloc, ReferralsState>(
      bloc: widget.referralsBloc,
      listener: (context, state) {
        if (state.status == ReferralsStatus.failure) {
          ToastUtil.showToast(
            context,
            title: 'Error',
            description: state.failure?.message ?? 'something went wrong',
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, state) {
        return Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 24.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const Text(
                  'Lawyers',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              SizedBox(height: 12.h),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                child: Row(
                  children: [
                    ChoiceChip(
                      label: const Text('All'),
                      selected: state.referralsType == ReferralsType.all,
                      onSelected: (value) => widget.referralsBloc.add(
                        const ReferralsTypeChanged(
                          referralsType: ReferralsType.all,
                        ),
                      ),
                      side: BorderSide(
                        color: state.referralsType == ReferralsType.all
                            ? LegalReferralColors.borderBlue
                            : Colors.grey.shade600,
                        width: 0.8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      selectedColor: LegalReferralColors.backgroundWhite255,
                      backgroundColor: LegalReferralColors.backgroundWhite255,
                      showCheckmark: false,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    ChoiceChip(
                      label: const Text('Completed'),
                      selected: state.referralsType == ReferralsType.completed,
                      onSelected: (value) => widget.referralsBloc.add(
                        const ReferralsTypeChanged(
                          referralsType: ReferralsType.completed,
                        ),
                      ),
                      side: BorderSide(
                        color: state.referralsType == ReferralsType.all
                            ? LegalReferralColors.borderBlue
                            : Colors.grey.shade600,
                        width: 0.8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      selectedColor: LegalReferralColors.backgroundWhite255,
                      backgroundColor: LegalReferralColors.backgroundWhite255,
                      showCheckmark: false,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                    ),
                    SizedBox(width: 8.w),
                    ChoiceChip(
                      label: const Text('Active'),
                      selected: state.referralsType == ReferralsType.active,
                      onSelected: (value) => widget.referralsBloc.add(
                        const ReferralsTypeChanged(
                          referralsType: ReferralsType.active,
                        ),
                      ),
                      side: BorderSide(
                        color: state.referralsType == ReferralsType.all
                            ? LegalReferralColors.borderBlue
                            : Colors.grey.shade600,
                        width: 0.8,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      selectedColor: LegalReferralColors.backgroundWhite255,
                      backgroundColor: LegalReferralColors.backgroundWhite255,
                      showCheckmark: false,
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12.h),
              Expanded(
                child: ListView.builder(
                  itemCount: state.referrals.length,
                  itemBuilder: (context, index) {
                    final referral = state.referrals[index];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(
                        14,
                        0,
                        18,
                        16,
                      ),
                      child: ReferralCard(
                        project: referral,
                        onTap: () {
                          widget.referralsBloc.add(
                            ReferralSelected(referral: referral),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
