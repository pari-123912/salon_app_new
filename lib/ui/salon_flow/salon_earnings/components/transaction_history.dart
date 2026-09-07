part of '../salon_earnings.dart';

class _TransactionHistory extends StatelessWidget {
  const _TransactionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: Spacing.normal),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  "Transaction history",
                  style: context.textTheme.headlineSmall?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Text(
                "View All",
                style: context.textTheme.bodyMedium?.copyWith(
                  color: context.colorScheme.secondaryContainer,
                  fontWeight: FontWeight.w600,
                  decorationColor: context.colorScheme.secondaryContainer,
                  decoration: TextDecoration.underline,
                ),
              ),
            ],
          ),
        ),
        Gap(Spacing.medium),
        ListView.separated(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return _TransactionHistoryCell();
          },
          separatorBuilder: (context, index) {
            return Gap(Spacing.small);
          },
          itemCount: 3,
        ),
      ],
    );
  }
}

class _TransactionHistoryCell extends StatelessWidget {
  const _TransactionHistoryCell({super.key});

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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sarah Al-Otaibi',
                  textAlign: TextAlign.left,
                  style: context.textTheme.titleMedium?.copyWith(
                    color: context.colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Gap(Spacing.xSmall),
                Text(
                  "Haircut & Styling Package",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  "14 Aug 2026",
                  style: context.textTheme.labelSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          Column(
            children: [
              Text(
                "+AED 95.00",
                style: context.textTheme.titleSmall?.copyWith(
                  color: context.colorScheme.secondaryContainer,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Gap(6),
              TransactionHistory.pending.status(context),
            ],
          ),
        ],
      ),
    );
  }
}
