part of '../salon_bookings.dart';

class _BookingHeaderCell extends StatelessWidget {
  final Bookings booking;

  const _BookingHeaderCell({required this.booking, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            NetworkImageBuilder(
              imageUrl:
                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10',
              height: 40,
              width: 40,
              shape: BoxShape.circle,
              boxFit: BoxFit.cover,
            ),

            Gap(Spacing.medium),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Sarah Al-Otaibi',
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.onSurface,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    'Silk press & trim · 90 min',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: context.colorScheme.primary,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ],
              ),
            ),

            booking.status(context),
          ],
        ),
        Gap(Spacing.medium),
        Divider(color: context.colorScheme.outlineVariant),
      ],
    );
  }
}
