import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/license_verification/domain/domain.dart';
import 'package:stream_transform/stream_transform.dart';

part 'license_verification_event.dart';
part 'license_verification_state.dart';

const _limit = 10;

const _throttleDuration = Duration(milliseconds: 100);

EventTransformer<E> _throttleDroppable<E>(Duration duration) {
  return (events, mapper) {
    return droppable<E>().call(events.throttle(duration), mapper);
  };
}

@injectable
class VerificationBloc extends Bloc<VerificationEvent, VerificationState> {
  VerificationBloc({
    required VerificationUsecase verificationUsecase,
  })  : _verificationUsecase = verificationUsecase,
        super(VerificationState.initial()) {
    on<VerificationTabChanged>(_onVerificationTabChanged);
    on<FetchLicenseVerifiedUsers>(
      _onFetchLicenseVerifiedUsers,
      transformer: _throttleDroppable(_throttleDuration),
    );
    on<FetchLicenseUnverifiedUsers>(
      _onFetchLicenseUnverifiedUsers,
      transformer: _throttleDroppable(_throttleDuration),
    );
    on<UserSelected>(_onUserSelected);
    on<LicenseApproved>(_onLicenseApproved);
    on<LicenseRejected>(_onLicenseRejected);
  }
  final VerificationUsecase _verificationUsecase;

  Future<void> _onVerificationTabChanged(
    VerificationTabChanged event,
    Emitter<VerificationState> emit,
  ) async {
    emit(
      state.copyWith(
        currentTab: event.tab,
        selectedIndex: 0,
        offset: 1,
        hasReachedMax: false,
        status: LicenseVerificationStatus.initial,
      ),
    );

    if (event.tab == LicenseVerificationTab.pending) {
      add(
        FetchLicenseUnverifiedUsers(),
      );
    } else {
      add(
        FetchLicenseVerifiedUsers(),
      );
    }
  }

  Future<void> _onFetchLicenseVerifiedUsers(
    FetchLicenseVerifiedUsers event,
    Emitter<VerificationState> emit,
  ) async {
    if (state.hasReachedMax) return;
    if (state.status == LicenseVerificationStatus.initial) {
      emit(state.copyWith(status: LicenseVerificationStatus.loading));
      final res = await _verificationUsecase.fetchVerifiedUsers(
        limit: _limit,
        offset: state.offset,
      );

      res.fold(
        (failure) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.failure,
              failure: failure,
            ),
          );
        },
        (users) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.success,
              verifiedUsers: users,
              offset: state.offset + 1,
              hasReachedMax: users.length < _limit,
            ),
          );
        },
      );
    } else {
      final res = await _verificationUsecase.fetchVerifiedUsers(
        limit: _limit,
        offset: state.offset,
      );

      res.fold(
        (failure) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.failure,
              failure: failure,
            ),
          );
        },
        (users) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.success,
              verifiedUsers: List.from(state.verifiedUsers)..addAll(users),
              offset: state.offset + 1,
              hasReachedMax: users.length < _limit,
            ),
          );
        },
      );
    }
  }

  Future<void> _onFetchLicenseUnverifiedUsers(
    FetchLicenseUnverifiedUsers event,
    Emitter<VerificationState> emit,
  ) async {
    if (state.hasReachedMax) return;

    if (state.status == LicenseVerificationStatus.initial) {
      emit(state.copyWith(status: LicenseVerificationStatus.loading));
      final res = await _verificationUsecase.fetchUnverifiedUsers(
        limit: _limit,
        offset: state.offset,
      );

      res.fold(
        (failure) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.failure,
              failure: failure,
            ),
          );
        },
        (users) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.success,
              unverifiedUsers: users,
              offset: state.offset + 1,
              hasReachedMax: users.length < _limit,
            ),
          );
        },
      );
    } else {
      final res = await _verificationUsecase.fetchUnverifiedUsers(
        limit: _limit,
        offset: state.offset,
      );

      res.fold(
        (failure) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.failure,
              failure: failure,
            ),
          );
        },
        (users) {
          emit(
            state.copyWith(
              status: LicenseVerificationStatus.success,
              unverifiedUsers: List.from(state.unverifiedUsers)..addAll(users),
              offset: state.offset + 1,
              hasReachedMax: users.length < _limit,
            ),
          );
        },
      );
    }
  }

  Future<void> _onUserSelected(
    UserSelected event,
    Emitter<VerificationState> emit,
  ) async {
    // final users = state.currentTab == VerificationTab.pending
    //     ? state.unverifiedUsers
    //     : state.verifiedUsers;

    emit(
      state.copyWith(
        selectedIndex: event.index,
        //selectedUser: users[event.index],
      ),
    );
  }

  Future<void> _onLicenseApproved(
    LicenseApproved event,
    Emitter<VerificationState> emit,
  ) async {
    final users = state.currentTab == LicenseVerificationTab.pending
        ? List<LicenseVerificationUser>.from(state.unverifiedUsers)
        : List<LicenseVerificationUser>.from(state.verifiedUsers);

    final selectedUsers = users[state.selectedIndex];

    emit(state.copyWith(status: LicenseVerificationStatus.loading));
    final res = await _verificationUsecase.approveLicense(
      // userId: state.selectedUser!.userId,
      userId: selectedUsers.userId,
    );

    res.fold(
      (failure) {
        emit(
          state.copyWith(
            status: LicenseVerificationStatus.failure,
            failure: failure,
          ),
        );
      },
      (response) {
        final users = state.currentTab == LicenseVerificationTab.pending
            ? List<LicenseVerificationUser>.from(state.unverifiedUsers)
            : List<LicenseVerificationUser>.from(state.verifiedUsers);

        final selectedIndex = state.selectedIndex;
        users.removeAt(selectedIndex);

        emit(
          state.copyWith(
            status: LicenseVerificationStatus.success,
            notificationMsg: response.message,
            selectedIndex: 0,
            unverifiedUsers: state.currentTab == LicenseVerificationTab.pending
                ? users
                : state.unverifiedUsers,
            verifiedUsers: state.currentTab == LicenseVerificationTab.approved
                ? users
                : state.verifiedUsers,
          ),
        );
      },
    );
  }

  Future<void> _onLicenseRejected(
    LicenseRejected event,
    Emitter<VerificationState> emit,
  ) async {
    final users = state.currentTab == LicenseVerificationTab.pending
        ? List<LicenseVerificationUser>.from(state.unverifiedUsers)
        : List<LicenseVerificationUser>.from(state.verifiedUsers);

    final selectedUsers = users[state.selectedIndex];

    emit(state.copyWith(status: LicenseVerificationStatus.loading));
    final res = await _verificationUsecase.rejectLicense(
      userId: selectedUsers.userId,
    );

    res.fold(
      (failure) {
        emit(
          state.copyWith(
            status: LicenseVerificationStatus.failure,
            failure: failure,
          ),
        );
      },
      (response) {
        final users = state.currentTab == LicenseVerificationTab.pending
            ? List<LicenseVerificationUser>.from(state.unverifiedUsers)
            : List<LicenseVerificationUser>.from(state.verifiedUsers);

        final selectedIndex = state.selectedIndex;

        users.removeAt(selectedIndex);

        emit(
          state.copyWith(
            status: LicenseVerificationStatus.success,
            notificationMsg: response.message,
            selectedIndex: 0,
            unverifiedUsers: state.currentTab == LicenseVerificationTab.pending
                ? users
                : state.unverifiedUsers,
            verifiedUsers: state.currentTab == LicenseVerificationTab.approved
                ? users
                : state.verifiedUsers,
          ),
        );
      },
    );
  }
}
