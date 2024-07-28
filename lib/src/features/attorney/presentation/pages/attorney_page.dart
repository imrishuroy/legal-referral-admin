import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:legal_referral_admin/src/core/common_widgets/root_layout.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/widgets/attorney_details.dart';

class AttorneyPage extends StatelessWidget {
  const AttorneyPage({required this.currentIndex, super.key});
  final int currentIndex;
  static const String name = 'attorneyPage';
  @override
  Widget build(BuildContext context) {
    return RootLayout(
      currentIndex: currentIndex,
      body: SlotLayout(
        config: <Breakpoint, SlotLayoutConfig>{
          Breakpoints.mediumAndUp: SlotLayout.from(
            key: const Key('Tablet'),
            builder: (context) => const AttorneyDetails(),
          ),
        },
      ),
    );
  }
}
