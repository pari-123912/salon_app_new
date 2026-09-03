part of '../booking_detail.dart';

class _ProfileCell extends StatelessWidget {
  const _ProfileCell({super.key});

  @override
  Widget build(BuildContext context) {
    return SalonFlowContainer(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          NetworkImageBuilder(
            imageUrl:
                'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRD4Yi-_5SKn657DiMfnKaX2JQFq_XQOvcVjvs5OBebaQ&s=10',
            height: 36,
            width: 36,
            shape: BoxShape.circle,
            boxFit: BoxFit.cover,
          ),

          Gap(Spacing.medium),

          Expanded(
            child: Text(
              'Sarah Al-Otaibi',
              textAlign: TextAlign.left,
              style: context.textTheme.titleMedium?.copyWith(
                color: context.colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          Bookings.paid.status(context),
        ],
      ),
    );
  }
}
