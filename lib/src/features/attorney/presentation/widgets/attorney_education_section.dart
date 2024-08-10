import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';

class AttorneyEducationSection extends StatefulWidget {
  const AttorneyEducationSection({
    required this.userId,
    super.key,
  });

  final String userId;

  @override
  State<AttorneyEducationSection> createState() =>
      _AttorneyEducationSectionState();
}

class _AttorneyEducationSectionState extends State<AttorneyEducationSection> {
  final _attorneyBloc = getIt<AttorneyBloc>();
  @override
  void initState() {
    _attorneyBloc.add(
      AttorneyEducationFetched(
        userId: widget.userId,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AttorneyProfileSection(
      title: 'Education',
      isCurrentUser: false,
      onTapAdd: () {},
      onTapEdit: () {},
      showAddButton: false,
      showEditButton: false,
      child: BlocBuilder<AttorneyBloc, AttorneyState>(
        bloc: _attorneyBloc,
        builder: (context, state) {
          return state.status == AttorneyStatus.loading
              ? const EducationShimmer()
              : ListView.builder(
                  itemCount: state.educations.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final education = state.educations[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 8.h,
                      ),
                      child: EducationTile(
                        education: education,
                      ),
                    );
                  },
                );
        },
      ),
    );
  }
}
