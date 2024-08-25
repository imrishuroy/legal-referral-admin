import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/core/config/config.dart';
import 'package:legal_referral_admin/src/core/constants/constants.dart';
import 'package:legal_referral_admin/src/core/utils/utils.dart';
import 'package:legal_referral_admin/src/features/faq/presentation/presentation.dart';
import 'package:toastification/toastification.dart';

class FAQPage extends StatefulWidget {
  const FAQPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'FaqPage';

  @override
  State<FAQPage> createState() => _FAQPageState();
}

class _FAQPageState extends State<FAQPage> {
  final _faqBloc = getIt<FAQBloc>();

  @override
  void initState() {
    _faqBloc.add(FAQFetched());
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return RootLayout(
      currentIndex: widget.currentIndex,
      body: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) {
              return Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 24.h,
                  horizontal: 24.w,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'FAQ',
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        CustomIconButton(
                          onTap: () => context.pushNamed(
                            AddFAQpage.name,
                            extra: AddFaqPageArgs(
                              faqBloc: _faqBloc,
                              currentIndex: 4,
                            ),
                          ),
                          icon: SvgPicture.asset(
                            IconStringConstants.addIcon,
                            colorFilter: const ColorFilter.mode(
                              Colors.blue,
                              BlendMode.srcIn,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    BlocConsumer<FAQBloc, FAQState>(
                      bloc: _faqBloc,
                      listener: (context, state) {
                        if (state.status == FaqStatus.failure) {
                          ToastUtil.showToast(
                            context,
                            title: 'Error',
                            description: state.failure?.message ??
                                'something went wrong',
                            type: ToastificationType.error,
                          );
                        }
                      },
                      builder: (context, state) {
                        final faqs = state.faqs;
                        return Expanded(
                          child: ListView.separated(
                            itemCount: faqs.length,
                            itemBuilder: (context, index) {
                              final faq = faqs[index];
                              debugPrint('faq: $faq');
                              return ExpansionTile(
                                title: Text(
                                  faq.question,
                                  style:
                                      Theme.of(context).textTheme.titleMedium,
                                ),
                                shape: const BeveledRectangleBorder(),
                                enableFeedback: false,
                                children: [
                                  ListTile(title: Text(faq.answer)),
                                ],
                              );
                            },
                            separatorBuilder: (context, index) {
                              return const Divider();
                            },
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        },
      ),
    );
  }
}
