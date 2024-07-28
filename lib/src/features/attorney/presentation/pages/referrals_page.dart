import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:legal_referral_admin/src/core/common_widgets/root_layout.dart';

class ReferralsPage extends StatelessWidget {
  const ReferralsPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'referralPage';
  @override
  Widget build(BuildContext context) {
    return RootLayout(
      bodyRatio: 0.65,
      currentIndex: currentIndex,
      body: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.small: SlotLayout.from(
            key: const Key('Mobile'),
            builder: (context) => const Center(
              child: Text('Layout Not supported!'),
            ),
          ),

          /// 2 column
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => Row(
              children: [
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: 30,
                    itemBuilder: (BuildContext context, int index) => Container(
                      height: 100,
                      margin: EdgeInsets.symmetric(
                        vertical: 2.h,
                        horizontal: 2.w,
                      ),
                      color: const Color.fromARGB(255, 236, 148, 142),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: 30,
                    itemBuilder: (BuildContext context, int index) => Container(
                      height: 100,
                      margin: EdgeInsets.symmetric(
                        vertical: 2.h,
                        horizontal: 2.w,
                      ),
                      color: const Color.fromARGB(255, 175, 236, 142),
                    ),
                  ),
                ),
              ],
            ),
          ),
        },
      ),
      secondaryBody: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          /// 1 column
          Breakpoints.large: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => ListView.builder(
              shrinkWrap: true,
              itemCount: 30,
              itemBuilder: (BuildContext context, int index) => Container(
                height: 100,
                margin: EdgeInsets.symmetric(vertical: 2.h, horizontal: 2.w),
                color: const Color.fromARGB(255, 142, 181, 236),
              ),
            ),
          ),
        },
      ),
    );
  }
}
