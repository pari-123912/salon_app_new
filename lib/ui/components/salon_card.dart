import 'package:flutter/cupertino.dart';
import 'package:gap/gap.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/generated/assets.gen.dart';
import 'package:salon_booking_app/resources/resources.dart';
import 'package:salon_booking_app/ui/components/rating_card.dart';
import 'package:salon_booking_app/utils/network_image_builder.dart';

class SalonsCard extends StatelessWidget {
  const SalonsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.medium),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.medium,
      ),
      child: Row(
        children: [
          NetworkImageBuilder(
            imageUrl:
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10",
            height: 56,
            width: 56,
            borderRadius: ShapeBorderRadius.medium,
            boxFit: BoxFit.cover,
          ),

          Gap(Spacing.medium),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "LAKME SALON",
                        style: context.textTheme.titleMedium?.copyWith(
                          color: context.colorScheme.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),

                    RatingCard(),
                  ],
                ),

                Gap(Spacing.xSmall),

                Text(
                  "Abu Dhabi Corniche",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),

                Gap(Spacing.xSmall),

                Text(
                  "Salon + Wellness & Spa",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
