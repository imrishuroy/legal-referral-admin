part of 'attorney_bloc.dart';

abstract class AttorneyEvent extends Equatable {
  const AttorneyEvent();

  @override
  List<Object> get props => [];
}

class AttorneysFetched extends AttorneyEvent {}

class AttorneyProfileFetched extends AttorneyEvent {
  const AttorneyProfileFetched({
    required this.userId,
  });

  final String userId;

  @override
  List<Object> get props => [userId];
}

class AttorneySocialsFetched extends AttorneyEvent {
  const AttorneySocialsFetched({
    required this.userId,
  });

  final String userId;

  @override
  List<Object> get props => [userId];
}

class AttorneyExperiencesFetched extends AttorneyEvent {
  const AttorneyExperiencesFetched({
    required this.userId,
  });

  final String userId;

  @override
  List<Object> get props => [userId];
}

class AttorneyEducationFetched extends AttorneyEvent {
  const AttorneyEducationFetched({
    required this.userId,
  });

  final String userId;

  @override
  List<Object> get props => [userId];
}
