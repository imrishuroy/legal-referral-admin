part of 'attorney_bloc.dart';

abstract class AttorneyEvent extends Equatable {
  const AttorneyEvent();

  @override
  List<Object> get props => [];
}

class AttorneysFetched extends AttorneyEvent {}
