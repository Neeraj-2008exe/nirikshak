// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/theme.dart';

/// Highlighted card flagging a price sticker observed over a printed price.
class StickerWarningCard extends StatelessWidget {
  const StickerWarningCard({super.key, required this.sticker});

  final StickerObs sticker;

  String get _headline {
    final stickerPrice = sticker.stickerMrp.isNotEmpty
        ? sticker.stickerMrp
        : sticker.stickerText;
    if (sticker.originalVisible && sticker.underlyingMrp.isNotEmpty) {
      return 'Price sticker found: ₹$stickerPrice over ₹${sticker.underlyingMrp}';
    }
    return 'Price sticker found: ₹$stickerPrice (original hidden)';
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.stickerBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.stickerBorder),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.local_offer_outlined,
            color: AppColors.stickerBorder,
            size: 22,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _headline,
                  style: textTheme.titleSmall?.copyWith(
                    color: AppColors.stickerFg,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (sticker.stickerText.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    'Sticker text: "${sticker.stickerText}"',
                    style: textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
