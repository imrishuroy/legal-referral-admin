import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class AttorneyProfileWidget extends StatefulWidget {
  const AttorneyProfileWidget({
    required this.userId,
    super.key,
  });

  final String userId;

  @override
  State<AttorneyProfileWidget> createState() => _AttorneyProfileWidgetState();
}

class _AttorneyProfileWidgetState extends State<AttorneyProfileWidget> {
  final _attorneyBloc = getIt<AttorneyBloc>();

  @override
  void initState() {
    _attorneyBloc.add(AttorneyProfileFetched(userId: widget.userId));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LegalReferralColors.primaryBackground,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: BlocConsumer<AttorneyBloc, AttorneyState>(
        bloc: _attorneyBloc,
        listener: (context, state) {
          if (state.status == AttorneyStatus.failure) {
            ToastUtil.showToast(
              context,
              title: 'Error',
              description: state.failure?.message ?? 'something went wrong',
              type: ToastificationType.error,
            );
          }
        },
        builder: (context, state) {
          final attorneyProfile = state.attorneyProfile;
          final avgBillingPerClient =
              attorneyProfile?.averageBillingPerClient == null
                  ? ''
                  : '\$${attorneyProfile?.averageBillingPerClient}';

          return state.status == AttorneyStatus.loading
              ? const AttorneyProfileShimmer()
              : SafeArea(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        SizedBox(
                          height: 4.h,
                        ),
                        ColoredBox(
                          color: LegalReferralColors.containerWhite500,
                          child: Column(
                            children: [
                              AttorneyProfileHeader(
                                attorneyProfile: attorneyProfile,
                              ),
                              SizedBox(
                                height: 8.h,
                              ),
                              Container(
                                padding: EdgeInsets.only(left: 16.w),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${attorneyProfile?.firstName ?? ''} '
                                      '${attorneyProfile?.lastName}',
                                      style: Theme.of(context)
                                          .textTheme
                                          .headlineMedium,
                                    ),
                                    Text(
                                      attorneyProfile?.practiceArea ?? '',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            color:
                                                LegalReferralColors.textGrey400,
                                          ),
                                    ),
                                    SizedBox(
                                      height: 8.h,
                                    ),
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          IconStringConstants.favIcon,
                                        ),
                                        Text(
                                          '4.3 by 433 attorneys',
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                color: LegalReferralColors
                                                    .textGrey400,
                                              ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      '898 Followers • 233 Connections',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleSmall
                                          ?.copyWith(
                                            color:
                                                LegalReferralColors.textBlue100,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 8.h,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: 2.h,
                        ),
                        AttorneyPricingSection(
                          attorneyProfile: attorneyProfile,
                          isCurrentUser: false,
                        ),
                        CustomProfileCard(
                          onTap: () {},
                          title: 'Average billing per client',
                          visibility: false,
                          child: Text.rich(
                            TextSpan(
                              text: avgBillingPerClient,
                              style: Theme.of(context).textTheme.displaySmall,
                              children: <TextSpan>[
                                TextSpan(
                                  text: attorneyProfile
                                              ?.averageBillingPerClient ==
                                          null
                                      ? ''
                                      : '/hr',
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                              ],
                            ),
                          ),
                        ),
                        CustomProfileCard(
                          onTap: () {},
                          visibility: false,
                          title: 'Case resolution rate',
                          child: Text(
                            attorneyProfile?.caseResolutionRate == null
                                ? ''
                                : '${attorneyProfile?.caseResolutionRate}%',
                            style: Theme.of(context).textTheme.displaySmall,
                          ),
                        ),
                        CustomProfileCard(
                          onTap: () {},
                          title: 'About',
                          visibility: false,
                          child: Text(
                            attorneyProfile?.about ?? '',
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        AttorneyProfileSocial(
                          userId: widget.userId,
                        ),
                        AttorneyExperience(
                          userId: widget.userId,
                          isCurrentUser: false,
                        ),
                        AttorneyEducationSection(
                          userId: widget.userId,
                        ),
                        const AttorneyReviewsSection(),
                      ],
                    ),
                  ),
                );
        },
      ),
    );
  }
}
