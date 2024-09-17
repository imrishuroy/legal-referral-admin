import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/referrals/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class LawyersList extends StatefulWidget {
  const LawyersList({
    required this.referralsBloc,
    super.key,
  });

  final ReferralsBloc referralsBloc;

  @override
  State<LawyersList> createState() => _LawyersListState();
}

class _LawyersListState extends State<LawyersList> {
  @override
  void initState() {
    widget.referralsBloc.add(LawyersFetched());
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
        final lawyers = state.lawyers;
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
              Expanded(
                child: state.lawyersStatus == LawyersStatus.loading
                    ? const LawyersListShimmer()
                    : ListView.separated(
                        itemCount: lawyers.length,
                        itemBuilder: (BuildContext context, int index) {
                          final lawyer = lawyers[index];
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: ListTile(
                              onTap: () => widget.referralsBloc.add(
                                LawyerSelected(lawyer: lawyer),
                              ),
                              hoverColor: Colors.blue.shade100.withOpacity(0.5),
                              leading: ClipRRect(
                                borderRadius: BorderRadius.circular(50),
                                child: CustomNetworkImage(
                                  imageUrl: lawyer.avatarUrl,
                                  width: 40,
                                  height: 40,
                                ),
                              ),
                              title: Text(
                                '${lawyer.firstName} ${lawyer.lastName}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              subtitle: const Text(
                                // TODO: fix this
                                // '${lawyer.referralCount} referrals',
                                '1 referrals',
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.grey,
                                ),
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Divider(
                              color: Colors.grey.shade300,
                              thickness: 1,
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
