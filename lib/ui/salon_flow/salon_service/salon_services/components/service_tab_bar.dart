part of '../salon_services.dart';
class _ServiceTabBar extends StatelessWidget {
  const _ServiceTabBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 40,
          margin: EdgeInsets.symmetric(
            horizontal: Spacing.normal,

          ),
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
              Tab(text: "Service"),
              Tab(text: "Package"),
            ],
          ),
        ),

        Gap(Spacing.medium),
        Expanded(child: TabBarView(children: [_Services(), _Package()])),
      ],
    );
  }
}
