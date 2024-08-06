import 'package:flutter/material.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';

class VerificationUserShimmer extends StatelessWidget {
  const VerificationUserShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomShimmer(
      child: Column(
        children: List.generate(12, (index) {
          return CustomShimmer(
            child: Container(
              height: 120,
              margin: const EdgeInsets.symmetric(
                vertical: 4,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          );
        }),
      ),
    );
  }
}
