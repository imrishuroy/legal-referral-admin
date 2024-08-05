import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/common_widgets.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class LicenseVerificationPage extends StatefulWidget {
  const LicenseVerificationPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'VerificationPage';

  @override
  State<LicenseVerificationPage> createState() =>
      _LicenseVerificationPageState();
}

class _LicenseVerificationPageState extends State<LicenseVerificationPage> {
  final _verificationBloc = getIt<VerificationBloc>();

  @override
  void initState() {
    _verificationBloc.add(
      FetchLicenseUnverifiedUsers(),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<VerificationBloc, VerificationState>(
      bloc: _verificationBloc,
      listener: (context, state) {
        if (state.status == LicenseVerificationStatus.failure) {
          ToastUtil.showToast(
            context,
            title: 'Error',
            description: state.failure?.message ?? 'something went wrong',
            type: ToastificationType.error,
          );
        }
      },
      builder: (context, state) {
        return RootLayout(
          bodyRatio: DynamicWidthUtil.getPartitionWidth(context),
          currentIndex: widget.currentIndex,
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
                  body: Padding(
                    padding: EdgeInsets.symmetric(
                      vertical: 20.w,
                      horizontal: 24.w,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Verification',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        SizedBox(height: 16.h),
                        Row(
                          children: [
                            CustomChip(
                              isSelected: state.currentTab ==
                                  LicenseVerificationTab.pending,
                              label: 'Pending',
                              onTap: () => _verificationBloc.add(
                                const VerificationTabChanged(
                                  tab: LicenseVerificationTab.pending,
                                ),
                              ),
                            ),
                            SizedBox(width: 8.w),
                            CustomChip(
                              isSelected: state.currentTab ==
                                  LicenseVerificationTab.approved,
                              label: 'Approved',
                              onTap: () => _verificationBloc.add(
                                const VerificationTabChanged(
                                  tab: LicenseVerificationTab.approved,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.h),
                        VerificationUsersList(
                          // users:
                          //     state.currentTab == LicenseVerificationTab.pending
                          //         ? state.unverifiedUsers
                          //         : state.verifiedUsers,
                          verificationBloc: _verificationBloc,
                          onUserSelected: (index) {
                            _verificationBloc.add(
                              UserSelected(index: index),
                            );
                          },
                          currentTab: state.currentTab,
                        ),
                      ],
                    ),
                  ),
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
                  body: BlocBuilder<VerificationBloc, VerificationState>(
                    bloc: _verificationBloc,
                    builder: (context, state) {
                      if (state.status == LicenseVerificationStatus.loading) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final selectedIndex = state.selectedIndex;
                      final selectedTab = state.currentTab;
                      final usersList =
                          selectedTab == LicenseVerificationTab.pending
                              ? state.unverifiedUsers
                              : state.verifiedUsers;
                      if (usersList.isEmpty) {
                        return Center(
                          child: Text(
                            'No user found',
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        );
                      }
                      final user = usersList[selectedIndex];
                      return Padding(
                        padding: EdgeInsets.symmetric(
                          vertical: 20.w,
                          horizontal: 24.w,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Details',
                              style: Theme.of(context).textTheme.headlineLarge,
                            ),
                            SizedBox(height: 16.h),
                            LicenseVerificationDetails(
                              tab: selectedTab,
                              user: user,
                              onApprove: () {
                                final userId = user?.userId;
                                if (userId != null) {
                                  _verificationBloc.add(
                                    LicenseApproved(userId: userId),
                                  );
                                }
                              },
                              onReject: () {
                                final userId = user?.userId;
                                if (userId != null) {
                                  _verificationBloc.add(
                                    LicenseRejected(userId: userId),
                                  );
                                }
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ),
            },
          ),
        );
      },
    );
  }
}
