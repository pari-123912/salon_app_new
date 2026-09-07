part of '../salon_earnings.dart';
class _WithDrawCell extends StatelessWidget {
  const _WithDrawCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.normal),
      margin: EdgeInsets.symmetric(horizontal: Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.onSecondary,
        borderRadius: ShapeBorderRadius.normal,
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Available to withdraw",
                      style: context.textTheme.labelSmall?.copyWith(
                        color: context.colorScheme.inverseSurface,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    Gap(Spacing.xSmall),
                    Text(
                      "AED 1,240.00",
                      style: context.textTheme.displaySmall?.copyWith(
                        color: context.colorScheme.onPrimary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(Spacing.medium),
                decoration: BoxDecoration(
                  color: context.colorScheme.outlineVariant,
                  shape: BoxShape.circle,
                ),
                child: Assets.icons.salonFlow.salonEarnings.icWithdraw.svg(),
              ),
            ],
          ),
          Gap(Spacing.large),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: context.colorScheme.secondaryContainer,
              fixedSize: Size(context.width, 34),
              side: BorderSide(color: context.colorScheme.secondaryContainer),
              shape: RoundedRectangleBorder(
                borderRadius: ShapeBorderRadius.xxLarge,
              ),
            ),
            onPressed: () {},
            child: Text(
              "Withdraw to Stripe",
              style: context.textTheme.labelSmall?.copyWith(
                color: context.colorScheme.onPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
