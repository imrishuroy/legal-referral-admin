import 'package:flutter/material.dart';
import 'package:legal_referral_admin/src/core/common_widgets/widgets.dart';
import 'package:legal_referral_admin/src/features/attorney/domain/domain.dart';
import 'package:legal_referral_admin/src/features/attorney/presentation/presentation.dart';

class AttorneyPricingSection extends StatefulWidget {
  const AttorneyPricingSection({
    required this.attorneyProfile,
    required this.isCurrentUser,
    super.key,
  });

  final AttorneyProfile? attorneyProfile;

  final bool isCurrentUser;

  @override
  State<AttorneyPricingSection> createState() => _AttorneyPricingSectionState();
}

class _AttorneyPricingSectionState extends State<AttorneyPricingSection> {
  @override
  Widget build(BuildContext context) {
    final price = Price(
      priceId: widget.attorneyProfile?.priceId,
      serviceType: widget.attorneyProfile?.serviceType,
      perHourPrice: widget.attorneyProfile?.perHourPrice,
      perHearingPrice: widget.attorneyProfile?.perHearingPrice,
      contingencyPrice: widget.attorneyProfile?.contingencyPrice,
      hybridPrice: widget.attorneyProfile?.hybridPrice,
    );
    return AttorneyProfileSection(
      title: 'Pricing',
      isCurrentUser: widget.isCurrentUser,
      onTapAdd: () {},
      onTapEdit: () {},
      showAddButton: false,
      showEditButton: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: _priceLabel(
                price,
              ),
              style: Theme.of(context).textTheme.headlineMedium,
              children: <TextSpan>[
                TextSpan(
                  text: _priceTrailing(widget.attorneyProfile?.serviceType),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),
          if (!widget.isCurrentUser) const SizedBox(height: 8),
          if (widget.isCurrentUser)
            Row(
              children: [
                Text(
                  'Open to refer',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const Spacer(),
                CustomSwitch(
                  value: widget.attorneyProfile?.openToReferral ?? false,
                  onChanged: (bool? value) {},
                ),
              ],
            ),
        ],
      ),
    );
  }

  String _priceLabel(
    Price price,
  ) {
    switch (price.serviceType) {
      case PriceServiceType.perHour:
        return '\$${price.perHourPrice ?? 'N/A'}';
      case PriceServiceType.perHearing:
        return '\$${price.perHearingPrice ?? 'N/A'}';
      case PriceServiceType.contingency:
        return price.contingencyPrice ?? 'N/A';
      case PriceServiceType.hybrid:
        return price.hybridPrice ?? 'N/A';
      default:
        return '';
    }
  }

  String _priceTrailing(PriceServiceType? serviceType) {
    switch (serviceType) {
      case PriceServiceType.perHour:
        return '/hr';
      case PriceServiceType.perHearing:
        return '/hearing';
      case PriceServiceType.contingency:
        return '% of total amount';
      default:
        return '';
    }
  }
}
