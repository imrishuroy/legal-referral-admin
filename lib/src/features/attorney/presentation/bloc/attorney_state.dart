part of 'attorney_bloc.dart';

enum AttorneyStatus { initial, loading, success, failure }

class AttorneyState extends Equatable {
  const AttorneyState({
    required this.status,
    required this.attorneys,
    this.attorneyProfile,
    this.socials = const <Social>[],
    this.experiences = const <AttorneyExperience>[],
    this.educations = const <Education>[],
    this.offset = 0,
    this.failure,
  });

  factory AttorneyState.initial() {
    return const AttorneyState(
      status: AttorneyStatus.initial,
      attorneys: <Attorney>[],
    );
  }

  final AttorneyStatus status;
  final List<Attorney?> attorneys;
  final AttorneyProfile? attorneyProfile;
  final List<Social?> socials;
  final List<AttorneyExperience?> experiences;
  final List<Education?> educations;
  final int offset;
  final Failure? failure;

  AttorneyState copyWith({
    AttorneyStatus? status,
    List<Attorney?>? attorneys,
    AttorneyProfile? attorneyProfile,
    List<Social?>? socials,
    List<AttorneyExperience?>? experiences,
    List<Education?>? educations,
    int? offset,
    Failure? failure,
  }) {
    return AttorneyState(
      status: status ?? this.status,
      attorneys: attorneys ?? this.attorneys,
      attorneyProfile: attorneyProfile ?? this.attorneyProfile,
      socials: socials ?? this.socials,
      experiences: experiences ?? this.experiences,
      educations: educations ?? this.educations,
      offset: offset ?? this.offset,
      failure: failure,
    );
  }

  @override
  List<Object?> get props => [
        status,
        attorneys,
        attorneyProfile,
        socials,
        experiences,
        offset,
        failure,
      ];
}
