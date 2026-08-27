part of '../discover.dart';

class _DiscoverTabBar extends StatelessWidget {
  const _DiscoverTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 40,
          padding: const EdgeInsets.all(Spacing.xSmall),
          decoration: BoxDecoration(
            color: context.colorScheme.onSurface.withColorOpacity(.05),
            borderRadius: ShapeBorderRadius.medium,
          ),
          child: TabBar(
            indicator: BoxDecoration(
              color: context.colorScheme.primaryContainer,
              borderRadius: ShapeBorderRadius.medium,
            ),
            indicatorSize: TabBarIndicatorSize.tab,
            dividerColor: Colors.transparent,
            labelColor: context.colorScheme.primary,
            labelStyle: context.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
            unselectedLabelColor: context.colorScheme.onSurface,
            tabs: [
              Tab(text: "Salons"),
              Tab(text: "Services"),
            ],
          ),
        ),

        Gap(Spacing.medium),

        Expanded(child: TabBarView(children: [_Salons(), _Services()])),
      ],
    );
  }
}

class _Salons extends StatelessWidget {
  const _Salons({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: 3,
      itemBuilder: (context, index) {
        return SalonsCard();
      },
      separatorBuilder: (context, index) {
        return Gap(Spacing.medium);
      },
    );
  }
}

class _Services extends StatelessWidget {
  const _Services({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(itemBuilder: (context, index) {
      return _ServiceCell();
    }, separatorBuilder: (context, index) {
      return Gap(Spacing.medium);
    }, itemCount: 3);
  }
}
class _ServiceCell extends StatelessWidget {
  const _ServiceCell({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Spacing.normal),
      decoration: BoxDecoration(
        color: context.colorScheme.primaryContainer,
        borderRadius: ShapeBorderRadius.medium,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Assets.icons.discover.icHairService.svg(),
          Gap(Spacing.medium),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Packages",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),

                    RatingCard(),
                  ],
                ),



                Text(
                  "Hair Do Salon",
                  style: context.textTheme.titleSmall?.copyWith(
                    color: context.colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Gap(Spacing.xSmall),

                Text(
                  "AED 25",
                  style: context.textTheme.titleSmall?.copyWith(
                    color: context.colorScheme.primary,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Gap(Spacing.xSmall),
                Divider(),
                Gap(Spacing.small),
                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: "by ",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      TextSpan(
                        text: "Glow Beauty Studio, Abu Dhabi Corniche",
                        style: context.textTheme.labelSmall?.copyWith(
                          color: context.colorScheme.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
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
