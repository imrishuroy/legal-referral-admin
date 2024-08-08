part of 'attorney_bloc.dart';

enum AttorneyStatus { initial, loading, success, failure }

class AttorneyState extends Equatable {
  const AttorneyState({
    required this.status,
    required this.attorneys,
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
  final List<Attorney> attorneys;
  final int offset;
  final Failure? failure;

  AttorneyState copyWith({
    AttorneyStatus? status,
    List<Attorney>? attorneys,
    int? offset,
    Failure? failure,
  }) {
    return AttorneyState(
      status: status ?? this.status,
      attorneys: attorneys ?? this.attorneys,
      offset: offset ?? this.offset,
      failure: failure,
    );
  }

  @override
  List<Object?> get props => [
        status,
        attorneys,
        failure,
      ];
}
