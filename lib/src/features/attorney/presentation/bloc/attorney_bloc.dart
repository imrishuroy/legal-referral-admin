
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'attorney_event.dart';
part 'attorney_state.dart';

class AttorneyBloc extends Bloc<AttorneyEvent, AttorneyState> {
  AttorneyBloc() : super(AttorneyInitial()) {
    on<AttorneyEvent>((event, emit) {
    
    });
  }
}
