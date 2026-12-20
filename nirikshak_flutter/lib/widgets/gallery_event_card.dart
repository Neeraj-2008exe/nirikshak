// Serverpod's Flutter packages still build on package:flutter/material.dart.
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:nirikshak_client/nirikshak_client.dart';

import '../app/relative_time.dart';
import '../app/theme.dart';

/// Gallery list card displaying a thumbnail, store/officer metadata, relative
/// timestamp, outcome chip, and any flagged rule codes.
class GalleryEventCard extends StatelessWidget {
  const GalleryEventCard({
    super.key,
    required this.event,
    required this.onTap,
    this.isHighlighted = false,
  });

  final InspectionEvent event;
  final VoidCallback onTap;
  final bool isHighlighted;

  @override
  Widget build(BuildContext context) {
    final style = OutcomeStyle.of(event.outcome);
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final imageUrl = event.imageUrl?.trim();

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppColors.brand50
            : colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(AppRadius.card),
        border: Border.all(
          color: isHighlighted ? AppColors.brand500 : AppColors.border,
          width: isHighlighted ? 1.5 : 1,
        ),
        boxShadow: isHighlighted ? AppShadows.glow : AppShadows.card,
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _Thumbnail(imageUrl: imageUrl),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      event.storeName,
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                        color: colors.onSurface,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${event.officerName} · ${formatRelativeTime(event.createdAt)}',
                      style: textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: style.backgroundColor,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            style.labelEn,
                            style: textTheme.labelSmall?.copyWith(
                              color: style.color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        for (final code in event.flaggedRuleCodes)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.outcomeNonComplianceBg,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              code,
                              style: textTheme.labelSmall?.copyWith(
                                color: AppColors.outcomeNonCompliance,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right,
                color: colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Thumbnail extends StatelessWidget {
  const _Thumbnail({required this.imageUrl});

  final String? imageUrl;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final url = imageUrl;

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: 64,
        height: 64,
        color: colors.surfaceContainerHigh,
        child: url == null || url.isEmpty
            ? Icon(
                Icons.inventory_2_outlined,
                color: colors.onSurfaceVariant,
                semanticLabel: 'No pack thumbnail',
              )
            : Image.network(
                url,
                fit: BoxFit.cover,
                semanticLabel: 'Pack inspection thumbnail',
                loadingBuilder: (context, child, progress) {
                  if (progress == null) {
                    return child;
                  }
                  return Center(
                    child: Icon(
                      Icons.image_outlined,
                      color: colors.onSurfaceVariant,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(
                      Icons.broken_image_outlined,
                      color: colors.onSurfaceVariant,
                      semanticLabel: 'Could not load thumbnail',
                    ),
                  );
                },
              ),
      ),
    );
  }
}
