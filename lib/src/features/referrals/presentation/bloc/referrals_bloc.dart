import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/referrals/domain/domain.dart';

part 'referrals_event.dart';
part 'referrals_state.dart';

@injectable
class ReferralsBloc extends Bloc<ReferralsEvent, ReferralsState> {
  ReferralsBloc({required ReferralsUsecase referralsUsecase})
      : _referralsUsecase = referralsUsecase,
        super(ReferralsState.initial()) {
    on<LawyersFetched>(_onLawyersFetched);
    on<LawyerSelected>(_onLawyerSelected);
    on<ReferralsTypeChanged>(_onReferralsTypeChanged);
    on<ReferralsFetched>(_onReferralsFetched);
    on<ReferralSelected>(_onReferralSelected);
  }

  final ReferralsUsecase _referralsUsecase;

  Future<void> _onLawyersFetched(
    LawyersFetched event,
    Emitter<ReferralsState> emit,
  ) async {
    emit(state.copyWith(lawyersStatus: LawyersStatus.loading));
    final res = await _referralsUsecase.fetchLawyers();

    res.fold(
      (failure) => emit(
        state.copyWith(
          lawyersStatus: LawyersStatus.failure,
          failure: failure,
        ),
      ),
      (lawyers) {
        Lawyer? selectedLawyer;
        if (lawyers.isNotEmpty) {
          selectedLawyer = lawyers.first;
        }

        emit(
          state.copyWith(
            lawyersStatus: LawyersStatus.success,
            lawyers: lawyers,
            selectedLawyer: selectedLawyer,
          ),
        );
      },
    );

    add(
      const ReferralsFetched(
        referralsType: ReferralsType.all,
      ),
    );
  }

  Future<void> _onLawyerSelected(
    LawyerSelected event,
    Emitter<ReferralsState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedLawyer: event.lawyer,
        referrals: [],
      ),
    );

    add(
      const ReferralsFetched(
        referralsType: ReferralsType.all,
      ),
    );
  }

  Future<void> _onReferralsTypeChanged(
    ReferralsTypeChanged event,
    Emitter<ReferralsState> emit,
  ) async {
    emit(
      state.copyWith(
        referralsType: event.referralsType,
      ),
    );

    final userId = state.selectedLawyer?.userId;
    if (userId == null) return;

    switch (event.referralsType) {
      case ReferralsType.all:
        await _fetchAllReferrals(emit, userId);
        break;
      case ReferralsType.completed:
        await _fetchCompletedReferrals(emit, userId);
        break;
      case ReferralsType.active:
        await _fetchActiveReferrals(
          emit,
          userId,
        );
        break;
    }
  }

  Future<void> _onReferralsFetched(
    ReferralsFetched event,
    Emitter<ReferralsState> emit,
  ) async {
    emit(state.copyWith(status: ReferralsStatus.loading));
    final userId = state.selectedLawyer?.userId;
    if (userId == null) return;

    switch (event.referralsType) {
      case ReferralsType.active:
        await _fetchActiveReferrals(emit, userId);
        break;
      case ReferralsType.completed:
        await _fetchCompletedReferrals(emit, userId);
        break;
      case ReferralsType.all:
        await _fetchAllReferrals(emit, userId);
        break;
    }

    final res = await _referralsUsecase.fetchAllReferrals(
      userId: userId,
    );

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: ReferralsStatus.failure,
          failure: failure,
        ),
      ),
      (referrals) {
        emit(
          state.copyWith(
            status: ReferralsStatus.success,
            referrals: referrals,
          ),
        );

        if (referrals.isNotEmpty) {
          add(
            ReferralSelected(
              referral: referrals.first,
            ),
          );
        }
      },
    );
  }

  Future<void> _fetchActiveReferrals(
    Emitter<ReferralsState> emit,
    String userId,
  ) async {
    final res = await _referralsUsecase.fetchActiveReferrals(userId: userId);

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: ReferralsStatus.failure,
          failure: failure,
        ),
      ),
      (referrals) {
        emit(
          state.copyWith(
            status: ReferralsStatus.success,
            referrals: referrals,
          ),
        );
      },
    );
  }

  Future<void> _fetchCompletedReferrals(
    Emitter<ReferralsState> emit,
    String userId,
  ) async {
    final res = await _referralsUsecase.fetchCompletedReferrals(userId: userId);

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: ReferralsStatus.failure,
          failure: failure,
        ),
      ),
      (referrals) {
        emit(
          state.copyWith(
            status: ReferralsStatus.success,
            referrals: referrals,
          ),
        );
      },
    );
  }

  Future<void> _fetchAllReferrals(
    Emitter<ReferralsState> emit,
    String userId,
  ) async {
    final res = await _referralsUsecase.fetchAllReferrals(
      userId: userId,
    );

    res.fold(
      (failure) => emit(
        state.copyWith(
          status: ReferralsStatus.failure,
          failure: failure,
        ),
      ),
      (referrals) {
        emit(
          state.copyWith(
            status: ReferralsStatus.success,
            referrals: referrals,
          ),
        );
      },
    );
  }

  Future<void> _onReferralSelected(
    ReferralSelected event,
    Emitter<ReferralsState> emit,
  ) async {
    emit(
      state.copyWith(
        selectedReferral: event.referral,
      ),
    );
  }
}
