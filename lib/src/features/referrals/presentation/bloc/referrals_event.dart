part of 'referrals_bloc.dart';

abstract class ReferralsEvent extends Equatable {
  const ReferralsEvent();

  @override
  List<Object> get props => [];
}

class LawyersFetched extends ReferralsEvent {}

class LawyerSelected extends ReferralsEvent {
  const LawyerSelected({
    required this.lawyer,
  });

  final Lawyer lawyer;

  @override
  List<Object> get props => [lawyer];
}

class ReferralsTypeChanged extends ReferralsEvent {
  const ReferralsTypeChanged({
    required this.referralsType,
  });

  final ReferralsType referralsType;

  @override
  List<Object> get props => [referralsType];
}

class ReferralsFetched extends ReferralsEvent {
  const ReferralsFetched({
    required this.referralsType,
  });

  final ReferralsType referralsType;

  @override
  List<Object> get props => [referralsType];
}

class ReferralSelected extends ReferralsEvent {
  const ReferralSelected({required this.referral});

  final Project referral;

  @override
  List<Object> get props => [referral];
}
