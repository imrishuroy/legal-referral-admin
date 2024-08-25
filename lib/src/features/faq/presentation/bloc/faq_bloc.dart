import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/features/faq/domain/domain.dart';

part 'faq_event.dart';
part 'faq_state.dart';

@injectable
class FAQBloc extends Bloc<FAQEvent, FAQState> {
  FAQBloc({required FAQUsecase faqUsecase})
      : _faqUsecase = faqUsecase,
        super(FAQState.initial()) {
    on<FAQCreated>(_onFAQCreated);
    on<FAQFetched>(_onFAQFetched);
  }

  final FAQUsecase _faqUsecase;

  Future<void> _onFAQCreated(
    FAQCreated event,
    Emitter<FAQState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FaqStatus.loading,
      ),
    );
    final result = await _faqUsecase.createFAQ(
      faq: event.faq,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: FaqStatus.failure,
          failure: failure,
        ),
      ),
      (faq) => emit(
        state.copyWith(
          status: FaqStatus.success,
          faqs: [...state.faqs, faq],
        ),
      ),
    );
  }

  Future<void> _onFAQFetched(
    FAQFetched event,
    Emitter<FAQState> emit,
  ) async {
    emit(
      state.copyWith(
        status: FaqStatus.loading,
      ),
    );

    final result = await _faqUsecase.fetchFAQs();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: FaqStatus.failure,
          failure: failure,
        ),
      ),
      (faqs) => emit(
        state.copyWith(
          status: FaqStatus.success,
          faqs: faqs,
        ),
      ),
    );
  }
}
