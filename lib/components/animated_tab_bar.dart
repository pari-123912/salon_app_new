import 'package:flutter/material.dart';
import 'package:salon_booking_app/core/core.dart';

class AnimatedTabBar extends StatefulWidget {
  final List<Widget> tabs;
  final List<Widget> children;
  final Widget header;
  final Color? backgroundColor;

  const AnimatedTabBar({
    super.key,
    required this.tabs,
    required this.children,
    required this.header,
    this.backgroundColor,
  }) : assert(tabs.length == children.length);

  @override
  State<AnimatedTabBar> createState() => _AnimatedTabBarState();
}

class _AnimatedTabBarState extends State<AnimatedTabBar>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;
  late final ScrollController _scrollController;

  late final List<GlobalKey> _sectionKeys;

  bool _isTabClicked = false;

  @override
  void initState() {
    super.initState();

    _controller = TabController(
      length: widget.tabs.length,
      vsync: this,
      animationDuration: const Duration(milliseconds: 500),
    );

    _scrollController = ScrollController();

    _sectionKeys = List.generate(
      widget.children.length,
          (_) => GlobalKey(),
    );

    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_handleScroll);
    _scrollController.dispose();
    _controller.dispose();
    super.dispose();
  }

  void _handleTabTap(int index) {
    _isTabClicked = true;

    _controller.animateTo(
      index,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );

    _scrollToSection(index);
  }

  Future<void> _scrollToSection(int index) async {
    final context = _sectionKeys[index].currentContext;

    if (context == null) {
      _isTabClicked = false;
      return;
    }

    await Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      alignment: 0,
    );

    _isTabClicked = false;
  }

  void _handleScroll() {
    if (_isTabClicked) return;
    if (!_scrollController.hasClients) return;

    var closestIndex = _controller.index;
    var closestDistance = double.infinity;

    for (var i = 0; i < _sectionKeys.length; i++) {
      final context = _sectionKeys[i].currentContext;

      if (context == null) continue;

      final renderObject = context.findRenderObject();

      if (renderObject is! RenderBox) continue;

      final position = renderObject.localToGlobal(
        Offset.zero,
      );

      final distance = position.dy.abs();

      if (distance < closestDistance) {
        closestDistance = distance;
        closestIndex = i;
      }
    }

    if (closestIndex != _controller.index) {
      _controller.animateTo(
        closestIndex,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        widget.header,

        SizedBox(
          height: 40,
          child: Material(
            color: widget.backgroundColor ??
                context.colorScheme.surface,
            child: TabBar(
              controller: _controller,
              isScrollable: true,
              tabAlignment: TabAlignment.center,
              tabs: widget.tabs,
              onTap: _handleTabTap,
              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicatorAnimation: TabIndicatorAnimation.elastic,
              indicator: UnderlineTabIndicator(
                borderSide: BorderSide(
                  width: 2,
                  color: context.colorScheme.primary,
                ),
                insets: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),
              ),
            ),
          ),
        ),

        Expanded(
          child: SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: List.generate(
                widget.children.length,
                    (index) {
                  return Container(
                    key: _sectionKeys[index],
                    child: widget.children[index],
                  );
                },
              ),
            ),
          ),
        ),
      ],
    );
  }
}