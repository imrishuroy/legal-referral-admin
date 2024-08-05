part of 'license_verification_bloc.dart';

abstract class VerificationEvent extends Equatable {
  const VerificationEvent();

  @override
  List<Object> get props => [];
}

class VerificationTabChanged extends VerificationEvent {
  const VerificationTabChanged({
    required this.tab,
  });
  final LicenseVerificationTab tab;

  @override
  List<Object> get props => [tab];
}

class FetchLicenseVerifiedUsers extends VerificationEvent {}

class FetchLicenseUnverifiedUsers extends VerificationEvent {}

class UserSelected extends VerificationEvent {
  const UserSelected({
    required this.index,
  });
  final int index;

  @override
  List<Object> get props => [index];
}

class LicenseApproved extends VerificationEvent {
  const LicenseApproved({
    required this.userId,
  });
  final String userId;

  @override
  List<Object> get props => [userId];
}

class LicenseRejected extends VerificationEvent {
  const LicenseRejected({
    required this.userId,
  });
  final String userId;

  @override
  List<Object> get props => [userId];
}
