import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/root_layout.dart';

class FaqPage extends StatelessWidget {
  const FaqPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'faqPage';
  @override
  Widget build(BuildContext context) {
    return RootLayout(
      currentIndex: currentIndex,
      body: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => ListView.builder(
              shrinkWrap: true,
              itemCount: 30,
              itemBuilder: (BuildContext context, int index) => Container(
                height: 100,
                margin: EdgeInsets.symmetric(
                  vertical: 2.h,
                  horizontal: 2.w,
                ),
                color: const Color.fromARGB(255, 142, 181, 236),
              ),
            ),
          ),
        },
      ),
    );
  }
}
