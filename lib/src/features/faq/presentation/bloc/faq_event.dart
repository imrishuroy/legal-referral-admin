part of 'faq_bloc.dart';

abstract class FAQEvent extends Equatable {
  const FAQEvent();

  @override
  List<Object> get props => [];
}

class FAQCreated extends FAQEvent {
  const FAQCreated({required this.faq});
  final FAQ faq;

  @override
  List<Object> get props => [faq];
}

class FAQFetched extends FAQEvent {}
