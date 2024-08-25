import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/faq/domain/domain.dart';
import 'package:legal_referral_admin/src/features/faq/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class AddFaqPageArgs {
  const AddFaqPageArgs({
    required this.faqBloc,
    required this.currentIndex,
  });

  final FAQBloc faqBloc;
  final int currentIndex;
}

class AddFAQpage extends StatefulWidget {
  const AddFAQpage({
    required this.args,
    super.key,
  });

  final AddFaqPageArgs args;

  static const name = 'AddFAQpage';

  @override
  State<AddFAQpage> createState() => _AddFAQpageState();
}

class _AddFAQpageState extends State<AddFAQpage> {
  final _questionController = TextEditingController();
  final _answerController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return RootLayout(
      currentIndex: widget.args.currentIndex,
      body: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) {
              return BlocConsumer<FAQBloc, FAQState>(
                bloc: widget.args.faqBloc,
                listener: (context, state) {
                  if (state.status == FaqStatus.failure) {
                    ToastUtil.showToast(
                      context,
                      title: 'Error',
                      description:
                          state.failure?.message ?? 'something went wrong',
                      type: ToastificationType.error,
                    );
                  } else if (state.status == FaqStatus.success) {
                    ToastUtil.showToast(
                      context,
                      title: 'Success',
                      description: 'FAQ added successfully',
                      type: ToastificationType.success,
                    );
                    _questionController.clear();
                    _answerController.clear();
                    context.pop();
                  }
                },
                builder: (context, state) {
                  if (state.status == FaqStatus.loading) {
                    return const CustomLoadingIndicator();
                  }
                  return Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 24.2,
                      vertical: 40.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'New Questions',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        CustomTextField(
                          controller: _questionController,
                          labelText: 'Enter question',
                          hintText: 'How can I create new add?',
                        ),
                        SizedBox(
                          height: 32.h,
                        ),
                        CustomTextField(
                          controller: _answerController,
                          labelText: 'Answer',
                          hintText:
                              'You can create advertisement in profile section',
                          minLines: 10,
                          maxLines: 10,
                        ),
                        SizedBox(
                          height: 32.h,
                        ),
                        CustomElevatedButton(
                          text: 'Add FAQ',
                          onTap: _addFAQ,
                        ),
                      ],
                    ),
                  );
                },
              );
            },
          ),
        },
      ),
    );
  }

  void _addFAQ() {
    final question = _questionController.text;
    final answer = _answerController.text;
    if (question.isNotEmpty && answer.isNotEmpty) {
      widget.args.faqBloc.add(
        FAQCreated(
          faq: FAQ(
            question: question,
            answer: answer,
          ),
        ),
      );
    }
  }
}
