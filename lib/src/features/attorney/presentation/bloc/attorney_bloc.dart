import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/failure.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

part 'attorney_event.dart';
part 'attorney_state.dart';

const _limit = 10;

@injectable
class AttorneyBloc extends Bloc<AttorneyEvent, AttorneyState> {
  AttorneyBloc({
    required AttorneyUsecase attorneyUsecase,
  })  : _attorneyUsecase = attorneyUsecase,
        super(AttorneyState.initial()) {
    on<AttorneysFetched>(_onAttorneysFetched);
  }

  final AttorneyUsecase _attorneyUsecase;

  Future<void> _onAttorneysFetched(
    AttorneysFetched event,
    Emitter<AttorneyState> emit,
  ) async {
    emit(state.copyWith(status: AttorneyStatus.loading));
    final res = await _attorneyUsecase.fetchAttorneys(
      limit: _limit,
      offset: state.offset,
    );

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: AttorneyStatus.failure,
          failure: failure,
        ),
      ),
      (attorneys) {
        emit(
          state.copyWith(
            status: AttorneyStatus.success,
            attorneys: attorneys,
          ),
        );
      },
    );
  }
}
