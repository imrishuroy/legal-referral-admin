part of 'license_verification_bloc.dart';

enum LicenseVerificationTab { pending, approved }

enum LicenseVerificationStatus { initial, loading, success, failure }

class VerificationState extends Equatable {
  const VerificationState({
    required this.currentTab,
    required this.status,
    this.offset = 1,
    this.hasReachedMax = false,
    this.selectedIndex = 0,
    this.selectedUser,
    this.notificationMsg,
    this.failure,
    this.verifiedUsers = const [],
    this.unverifiedUsers = const [],
  });

  factory VerificationState.initial() {
    return const VerificationState(
      currentTab: LicenseVerificationTab.pending,
      status: LicenseVerificationStatus.initial,
    );
  }

  final LicenseVerificationTab currentTab;
  final int offset;
  final bool hasReachedMax;
  final List<LicenseVerificationUser?> verifiedUsers;
  final List<LicenseVerificationUser?> unverifiedUsers;
  final int selectedIndex;
  final LicenseVerificationUser? selectedUser;
  final String? notificationMsg;

  final Failure? failure;
  final LicenseVerificationStatus status;

  VerificationState copyWith({
    LicenseVerificationTab? currentTab,
    int? offset,
    bool? hasReachedMax,
    List<LicenseVerificationUser?>? verifiedUsers,
    List<LicenseVerificationUser?>? unverifiedUsers,
    int? selectedIndex,
    String? notificationMsg,
    LicenseVerificationUser? selectedUser,
    Failure? failure,
    LicenseVerificationStatus? status,
  }) {
    return VerificationState(
      currentTab: currentTab ?? this.currentTab,
      offset: offset ?? this.offset,
      hasReachedMax: hasReachedMax ?? this.hasReachedMax,
      verifiedUsers: verifiedUsers ?? this.verifiedUsers,
      unverifiedUsers: unverifiedUsers ?? this.unverifiedUsers,
      selectedIndex: selectedIndex ?? this.selectedIndex,
      selectedUser: selectedUser ?? this.selectedUser,
      notificationMsg: notificationMsg ?? this.notificationMsg,
      failure: failure ?? this.failure,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
        currentTab,
        offset,
        hasReachedMax,
        verifiedUsers,
        unverifiedUsers,
        selectedIndex,
        notificationMsg,
        selectedUser,
        failure,
        status,
      ];
}
