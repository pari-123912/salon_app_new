
import 'package:flutter/cupertino.dart';
import 'package:salon_booking_app/core/core.dart';
import 'package:salon_booking_app/utils/common_button.dart';

class TitleRow extends StatelessWidget {
  final String title;
  final Widget trailingWidget;
  final VoidCallback? onTap;
  final TextStyle? textStyle;

  const TitleRow({
    super.key,
    required this.title,
    this.onTap,
    required this.trailingWidget, this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: textStyle?? context.textTheme.titleLarge?.copyWith(
              color: context.colorScheme.onSurface,
            ),
          ),
        ),
        CommonButton.cupertino(onTap: onTap, child: trailingWidget),
      ],
    );
  }
}
