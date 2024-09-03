import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/features/license_verification/presentation/presentation.dart';

class VerificationUsersList extends StatefulWidget {
  const VerificationUsersList({
    required this.verificationBloc,
    required this.onUserSelected,
    required this.currentTab,
    super.key,
  });

  final VerificationBloc verificationBloc;
  final Function(int index) onUserSelected;
  final LicenseVerificationTab currentTab;

  @override
  State<VerificationUsersList> createState() => _VerificationUsersListState();
}

class _VerificationUsersListState extends State<VerificationUsersList> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    _fetchUsers();
    _scrollController.addListener(_onScroll);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerificationBloc, VerificationState>(
      bloc: widget.verificationBloc,
      builder: (context, state) {
        if (state.status == LicenseVerificationStatus.loading) {
          return const VerificationUserShimmer();
        }
        return Expanded(
          child: ListView.separated(
            controller: _scrollController,
            itemCount: state.currentTab == LicenseVerificationTab.pending
                ? state.unverifiedUsers.length
                : state.verifiedUsers.length,
            itemBuilder: (BuildContext context, int index) {
              final user = state.currentTab == LicenseVerificationTab.pending
                  ? state.unverifiedUsers[index]
                  : state.verifiedUsers[index];

              return LicenseVerificationUserTile(
                onTap: () => widget.onUserSelected(index),
                user: user,
              );
            },
            separatorBuilder: (context, index) => const Divider(
              color: LegalReferralColors.lightGreyShade10,
            ),
          ),
        );
      },
    );
  }

  void _fetchUsers() {
    if (widget.currentTab == LicenseVerificationTab.pending) {
      widget.verificationBloc.add(
        FetchLicenseUnverifiedUsers(),
      );
    } else {
      widget.verificationBloc.add(
        FetchLicenseVerifiedUsers(),
      );
    }
  }

  void _onScroll() {
    if (_isBottom) {
      _fetchUsers();
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    super.dispose();
  }
}
