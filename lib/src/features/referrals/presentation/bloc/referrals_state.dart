part of 'referrals_bloc.dart';

enum LawyersStatus { initial, loading, success, failure }

enum ReferralsStatus { initial, loading, success, failure }

enum ReferralsType { all, completed, active }

class ReferralsState extends Equatable {
  const ReferralsState({
    required this.lawyers,
    required this.referralsType,
    required this.referrals,
    required this.failure,
    required this.status,
    required this.lawyersStatus,
    this.selectedLawyer,
    this.selectedReferral,
  });

  factory ReferralsState.initial() {
    return const ReferralsState(
      lawyers: <Lawyer>[],
      referralsType: ReferralsType.all,
      referrals: <Project>[],
      lawyersStatus: LawyersStatus.initial,
      status: ReferralsStatus.initial,
      failure: null,
    );
  }

  final List<Lawyer> lawyers;
  final Lawyer? selectedLawyer;
  final ReferralsType referralsType;
  final List<Project> referrals;
  final Project? selectedReferral;
  final Failure? failure;
  final LawyersStatus lawyersStatus;
  final ReferralsStatus status;

  ReferralsState copyWith({
    List<Lawyer>? lawyers,
    Lawyer? selectedLawyer,
    ReferralsType? referralsType,
    List<Project>? referrals,
    Project? selectedReferral,
    Failure? failure,
    LawyersStatus? lawyersStatus,
    ReferralsStatus? status,
  }) {
    return ReferralsState(
      lawyers: lawyers ?? this.lawyers,
      selectedLawyer: selectedLawyer ?? this.selectedLawyer,
      referralsType: referralsType ?? this.referralsType,
      referrals: referrals ?? this.referrals,
      selectedReferral: selectedReferral,
      failure: failure ?? this.failure,
      lawyersStatus: lawyersStatus ?? this.lawyersStatus,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
        lawyers,
        selectedLawyer,
        referralsType,
        referrals,
        selectedReferral,
        failure,
        lawyersStatus,
        status,
      ];
}
