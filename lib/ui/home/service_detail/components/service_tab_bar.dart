part of '../service_detail.dart';
class _ServiceTabBar extends StatelessWidget {
  const _ServiceTabBar({super.key});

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

        Expanded(child: TabBarView(children: [_Salons(), _Salons()])),
      ],
    );
  }
}

