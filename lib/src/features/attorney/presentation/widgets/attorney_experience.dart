import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';

class AttorneyExperience extends StatefulWidget {
  const AttorneyExperience({
    required this.userId,
    required this.isCurrentUser,
    super.key,
  });

  final String userId;
  final bool isCurrentUser;

  @override
  State<AttorneyExperience> createState() => _AttorneyExperienceState();
}

class _AttorneyExperienceState extends State<AttorneyExperience> {
  final _attorneyBloc = getIt<AttorneyBloc>();

  @override
  void initState() {
    _attorneyBloc.add(
      AttorneyExperiencesFetched(
        userId: widget.userId,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AttorneyProfileSection(
      title: 'Experience',
      isCurrentUser: widget.isCurrentUser,
      onTapAdd: () {},
      onTapEdit: () {},
      showAddButton: false,
      showEditButton: false,
      child: BlocBuilder<AttorneyBloc, AttorneyState>(
        bloc: _attorneyBloc,
        builder: (context, state) {
          return state.status == AttorneyStatus.loading
              ? const ExperienceShimmer()
              : ListView.builder(
                  itemCount: state.experiences.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    final attorneyExperience = state.experiences[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 8.h,
                      ),
                      child: ExperienceTile(
                        attorneyExperience: attorneyExperience,
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
