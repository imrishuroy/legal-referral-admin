import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/failure.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';

part 'attorney_event.dart';
part 'attorney_state.dart';

const _limit = 100;

@injectable
class AttorneyBloc extends Bloc<AttorneyEvent, AttorneyState> {
  AttorneyBloc({
    required AttorneyUsecase attorneyUsecase,
  })  : _attorneyUsecase = attorneyUsecase,
        super(AttorneyState.initial()) {
    on<AttorneysFetched>(_onAttorneysFetched);
    on<AttorneyProfileFetched>(_onAttorneyProfileFetched);
    on<AttorneySocialsFetched>(_onAttorneySocialsFetched);
    on<AttorneyExperiencesFetched>(_onAttorneyExperiencesFetched);
    on<AttorneyEducationFetched>(_onAttorneyEducationFetched);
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

  Future<void> _onAttorneyProfileFetched(
    AttorneyProfileFetched event,
    Emitter<AttorneyState> emit,
  ) async {
    emit(state.copyWith(status: AttorneyStatus.loading));
    final res = await _attorneyUsecase.fetchAttorneyProfile(
      userId: event.userId,
    );

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: AttorneyStatus.failure,
          failure: failure,
        ),
      ),
      (profile) {
        emit(
          state.copyWith(
            status: AttorneyStatus.success,
            attorneyProfile: profile,
          ),
        );
      },
    );
  }

  Future<void> _onAttorneySocialsFetched(
    AttorneySocialsFetched event,
    Emitter<AttorneyState> emit,
  ) async {
    emit(state.copyWith(status: AttorneyStatus.loading));
    final res = await _attorneyUsecase.fetchSocials(
      userId: event.userId,
    );

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: AttorneyStatus.failure,
          failure: failure,
        ),
      ),
      (socials) {
        emit(
          state.copyWith(
            status: AttorneyStatus.success,
            socials: socials,
          ),
        );
      },
    );
  }

  Future<void> _onAttorneyExperiencesFetched(
    AttorneyExperiencesFetched event,
    Emitter<AttorneyState> emit,
  ) async {
    emit(state.copyWith(status: AttorneyStatus.loading));
    final res = await _attorneyUsecase.fetchExperiences(
      userId: event.userId,
    );

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: AttorneyStatus.failure,
          failure: failure,
        ),
      ),
      (experiences) {
        emit(
          state.copyWith(
            status: AttorneyStatus.success,
            experiences: experiences,
          ),
        );
      },
    );
  }

  Future<void> _onAttorneyEducationFetched(
    AttorneyEducationFetched event,
    Emitter<AttorneyState> emit,
  ) async {
    emit(state.copyWith(status: AttorneyStatus.loading));
    final res = await _attorneyUsecase.fetchEducations(
      userId: event.userId,
    );

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: AttorneyStatus.failure,
          failure: failure,
        ),
      ),
      (educations) {
        emit(
          state.copyWith(
            status: AttorneyStatus.success,
            educations: educations,
          ),
        );
      },
    );
  }
}
