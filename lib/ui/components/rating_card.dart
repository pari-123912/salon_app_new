
import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/generated/assets.gen.dart';
import 'package:salon_booking_app/resources/resources.dart';

class RatingCard extends StatelessWidget {
  const RatingCard({super.key});

  @override
  Widget build(BuildContext context) {
    return     Container(
      padding: EdgeInsets.all(Spacing.xSmall),
      decoration: BoxDecoration(
        color: AppColors.ratingContainer.withColorOpacity(.12),
        borderRadius: ShapeBorderRadius.xxLarge,
      ),
      child: Row(
        children: [
          Assets.icons.home.icStar.svg(),

          Gap(Spacing.xSmall),

          Text(
            "4.9",
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurface,
              fontWeight: FontWeight.w400,
            ),
          ),

          Text(
            " (128)",
            style: context.textTheme.labelSmall?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
