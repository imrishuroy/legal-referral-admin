part of 'faq_bloc.dart';

enum FaqStatus { initial, loading, success, failure }

class FAQState extends Equatable {
  const FAQState({
    required this.faqs,
    required this.status,
    this.failure,
  });

  factory FAQState.initial() {
    return const FAQState(
      status: FaqStatus.initial,
      faqs: [],
    );
  }

  final List<FAQ> faqs;
  final Failure? failure;
  final FaqStatus status;

  FAQState copyWith({
    List<FAQ>? faqs,
    Failure? failure,
    FaqStatus? status,
  }) {
    return FAQState(
      faqs: faqs ?? this.faqs,
      failure: failure ?? this.failure,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
        faqs,
        failure,
        status,
      ];
}
