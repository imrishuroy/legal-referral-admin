import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';

class AttorneyProfileSocial extends StatefulWidget {
  const AttorneyProfileSocial({
    required this.userId,
    super.key,
  });

  final String userId;

  @override
  State<AttorneyProfileSocial> createState() => _AttorneyProfileSocialState();
}

class _AttorneyProfileSocialState extends State<AttorneyProfileSocial> {
  final _attorneyBloc = getIt<AttorneyBloc>();

  @override
  void initState() {
    _attorneyBloc.add(
      AttorneySocialsFetched(
        userId: widget.userId,
      ),
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AttorneyProfileSection(
      title: 'Social',
      isCurrentUser: false,
      showAddButton: false,
      showEditButton: false,
      onTapAdd: () {},
      onTapEdit: () {},
      child: BlocBuilder<AttorneyBloc, AttorneyState>(
        bloc: _attorneyBloc,
        builder: (context, state) {
          return state.status == AttorneyStatus.loading
              ? const SocialShimmer()
              : ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemCount: state.socials.length,
                  itemBuilder: (context, index) {
                    final social = state.socials[index];
                    return SocialTile(
                      social: social,
                    );
                  },
                );
        },
      ),
    );
  }
}
