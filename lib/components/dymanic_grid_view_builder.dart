import 'package:flutter/cupertino.dart';

class DynamicHeightGridView extends StatelessWidget {
  const DynamicHeightGridView({
    super.key,
    required this.builder,
    required this.itemCount,
    required this.crossAxisCount,
    this.crossAxisSpacing = 8,
    this.mainAxisSpacing = 8,
    this.rowCrossAxisAlignment = CrossAxisAlignment.start,
    this.controller,
    this.padding,
    this.shrinkWrap = false,
    this.physics,
  });

  final IndexedWidgetBuilder builder;
  final int itemCount;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final CrossAxisAlignment rowCrossAxisAlignment;
  final EdgeInsetsGeometry? padding;
  final ScrollPhysics? physics;
  final ScrollController? controller;
  final bool shrinkWrap;

  //it decides how many column we have to make
  int columnLength() {
    if (itemCount % crossAxisCount == 0) {
      return itemCount ~/ crossAxisCount;
    } else {
      return (itemCount ~/ crossAxisCount) + 1;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: controller,
      shrinkWrap: shrinkWrap,
      physics: physics,
      padding: padding,
      itemBuilder: (ctx, columnIndex) {
        return _GridRow(
          columnIndex: columnIndex,
          builder: builder,
          itemCount: itemCount,
          crossAxisCount: crossAxisCount,
          crossAxisSpacing: crossAxisSpacing,
          mainAxisSpacing: mainAxisSpacing,
          crossAxisAlignment: rowCrossAxisAlignment,
        );
      },
      itemCount: columnLength(),
    );
  }
}

class _GridRow extends StatelessWidget {
  const _GridRow({
    required this.columnIndex,
    required this.builder,
    required this.itemCount,
    required this.crossAxisCount,
    required this.crossAxisSpacing,
    required this.mainAxisSpacing,
    required this.crossAxisAlignment,
  });

  final IndexedWidgetBuilder builder;
  final int itemCount;
  final int crossAxisCount;
  final double crossAxisSpacing;
  final double mainAxisSpacing;
  final CrossAxisAlignment crossAxisAlignment;
  final int columnIndex;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsGeometry.only(
          top: (columnIndex == 0) ? 0 : mainAxisSpacing),
      child: Row(
        crossAxisAlignment: crossAxisAlignment,
        //it place sized_box on even places like 2 , 4 , 6 , 8
        children: List.generate((crossAxisCount * 2) - 1, (rowIndex) {
          final rowNum = rowIndex + 1;
          if (rowNum % 2 == 0) {
            return SizedBox(width: crossAxisSpacing);
          }

          //this logic is for when we make this grid view widgets like shell sized box shell so basically 3 widgets
          //but is make it like
          // shell sized_box shell
          // 0                 1
          final rowItemIndex = ((rowNum + 1) ~/ 2) - 1;
          final itemIndex = (columnIndex * crossAxisCount) + rowItemIndex;
          if (itemIndex > itemCount - 1) {
            return Expanded(child: SizedBox());
          }
          return Expanded(child: builder(context, itemIndex));
        }),
      ),
    );
  }
}
