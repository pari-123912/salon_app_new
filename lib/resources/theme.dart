part of 'resources.dart';

ThemeData get lightTheme => _getThemeData(_colorScheme);

ThemeData _getThemeData(ColorScheme colorScheme) =>
    ThemeData(
      useMaterial3: true,
      fontFamily: FontFamily.figtree,
      colorScheme: colorScheme,
      brightness: colorScheme.brightness,
      scaffoldBackgroundColor: colorScheme.surface,
      primaryColor: colorScheme.primary,
      extensions: {appColor},
      canvasColor: colorScheme.surface,
      visualDensity: VisualDensity.standard,
      textTheme: _textTheme(colorScheme),
      snackBarTheme: _snackBarThemeData(colorScheme),
      dialogTheme: _dialogTheme(colorScheme),
      bottomSheetTheme: _bottomSheetThemeData(colorScheme),
      datePickerTheme: _datePickerThemeData(colorScheme),
      timePickerTheme: _timePickerThemeData(colorScheme),
      scrollbarTheme: _scrollbarThemeData(colorScheme),
      popupMenuTheme: _popupMenuThemeData(colorScheme),
      appBarTheme: _appBarTheme(colorScheme),
      checkboxTheme: _checkBoxThemeData(colorScheme),
      bottomNavigationBarTheme: _bottomNavigationBarThemeData(colorScheme),
      elevatedButtonTheme: _elevatedButtonThemeData(colorScheme),
      outlinedButtonTheme: _outlinedButtonThemeData(colorScheme),
      dropdownMenuTheme: _dropdownMenuThemeData(colorScheme),
      filledButtonTheme: _filledButtonThemeData(colorScheme),

      sliderTheme: _sliderTheme(colorScheme),

      inputDecorationTheme: _inputDecorationTheme(colorScheme),
      textButtonTheme: _textButtonThemeData(colorScheme),
      tabBarTheme: TabBarThemeData(indicatorColor: colorScheme.primary),
      dividerTheme: DividerThemeData(
        color: colorScheme.outline,
        space: 1,
        thickness: 1,
      ),
    );

ColorScheme get _colorScheme =>
    const ColorScheme(
      brightness: Brightness.light,
      primary: Color(0xFF6E3047),
      onPrimary: Color(0xffffffff),
      primaryContainer: Color(0xffFFFFFF),
      onPrimaryContainer: Color(0xff6E3047),
      secondary: Color(0xFFF7ECF2),
      onSecondary: Color(0xFF6E3047),
      secondaryContainer: Color(0xFFB44E78),
      onSecondaryContainer: Color(0xFFFFFFFF),
      error: Color(0xffffb4ab),
      onError: Color(0xff690005),
      errorContainer: Color(0xffDC2626),
      onSecondaryFixed: Color(0xFF7B6D7E),
      onErrorContainer: Color(0xffffdad6),
      surface: Color(0xFFFBF4EE),
      onSurface: Color(0xFF000000),
      inverseSurface: Color(0xFFF5F5F0),
      onSurfaceVariant: Color(0xFF5C4E5F),
      outline: Color(0xFFE7E3E8),
      outlineVariant: Color(0xFFF7ECF2),
      surfaceContainerHigh: Color(0xFFAB9DAE),
      shadow: Color(0xff000000),

      surfaceTint: Color(0xffF5F4F5),
    );

StatusColor get appColor =>
    StatusColor(
      info: Color(0xFF6E3047),
      onInfo: Color(0xFFFFFFFF),
      warning: Color(0xFFF1A62D),
      onWarning: Color(0xFFFFFFFF),
      failure: Color(0xFFDC2626),
      onFailure: Color(0xFFFFFFFF),
      success: Color(0xFF17995C),
      onSuccess: Color(0xFFFFFFFF),
    );

TextTheme _textTheme(ColorScheme colorScheme) {
  return TextTheme(
    displayLarge: TextStyle(
      fontSize: 40,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.serifPro,
    ),
    displayMedium: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.serifPro,
    ),
    displaySmall: TextStyle(
      fontSize: 28,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.serifPro,
    ),
    headlineLarge: TextStyle(
      fontSize: 36,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.serifPro,
    ),
    headlineMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.serifPro,
    ),
    headlineSmall: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w700,
      fontFamily: FontFamily.serifPro,
    ),
    titleLarge: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.w600,
      fontFamily: FontFamily.serifPro,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      fontFamily: FontFamily.serifPro,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: FontFamily.serifPro,
    ),
    bodyLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: FontFamily.figtree,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      fontFamily: FontFamily.figtree,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      fontFamily: FontFamily.figtree,
    ),
    labelLarge: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      fontFamily: FontFamily.figtree,
    ),
    labelMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      fontFamily: FontFamily.figtree,
    ),
    labelSmall: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w400,
      color: colorScheme.onSurfaceVariant,
      fontFamily: FontFamily.figtree,
    ),
  );
}

SnackBarThemeData _snackBarThemeData(ColorScheme colorScheme) {
  return SnackBarThemeData(
    backgroundColor: colorScheme.primary,
    insetPadding: const EdgeInsets.fromLTRB(
      Spacing.normal,
      Spacing.normal,
      Spacing.normal,
      Spacing.small,
    ),
    shape: const RoundedRectangleBorder(borderRadius: ShapeBorderRadius.small),
    behavior: SnackBarBehavior.floating,
    elevation: 8,
    actionTextColor: colorScheme.onPrimary,
    disabledActionTextColor: colorScheme.onSurfaceVariant,
  );
}

DialogThemeData _dialogTheme(ColorScheme colorScheme) {
  return DialogThemeData(
    backgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(borderRadius: ShapeBorderRadius.normal),
    elevation: 4,
    barrierColor: Colors.black.withColorOpacity(0.7),
  );
}

BottomSheetThemeData _bottomSheetThemeData(ColorScheme colorScheme) {
  return BottomSheetThemeData(
    backgroundColor: colorScheme.surfaceContainer,
    modalBackgroundColor: colorScheme.surfaceContainer,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: RadiusValues.xLarge),
    ),
    clipBehavior: Clip.antiAliasWithSaveLayer,
  );
}

DatePickerThemeData _datePickerThemeData(ColorScheme colorScheme) {
  return DatePickerThemeData(
    shape: const RoundedRectangleBorder(borderRadius: ShapeBorderRadius.xLarge),
    headerBackgroundColor: colorScheme.primary,
    headerForegroundColor: colorScheme.onPrimary,
  );
}

TimePickerThemeData _timePickerThemeData(ColorScheme colorScheme) {
  return TimePickerThemeData(
    shape: RoundedRectangleBorder(borderRadius: ShapeBorderRadius.large),
    backgroundColor: colorScheme.surface,
    padding: EdgeInsets.all(Spacing.normal),
    dialBackgroundColor: colorScheme.surfaceContainer,
    helpTextStyle: _textTheme(colorScheme).labelSmall?.copyWith(
      color: colorScheme.onPrimaryContainer,
      fontWeight: FontWeight.w500,
      letterSpacing: 1,
    ),
    timeSelectorSeparatorColor: WidgetStatePropertyAll(
      colorScheme.onPrimaryContainer,
    ),
    timeSelectorSeparatorTextStyle: WidgetStatePropertyAll(
      _textTheme(
        colorScheme,
      ).headlineLarge?.copyWith(color: colorScheme.primary),
    ),
    hourMinuteShape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: BorderSide(color: colorScheme.onPrimaryFixed),
    ),
    hourMinuteColor: colorScheme.onPrimaryFixed.withColorOpacity(.35),
    hourMinuteTextColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return colorScheme.primary;
      }
      return colorScheme.onSurface;
    }),
    dayPeriodShape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
    ),
    dayPeriodBorderSide: BorderSide(color: colorScheme.outline),
    dialTextColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return colorScheme.onSurface;
      }
      return colorScheme.onSurfaceVariant;
    }),
    dayPeriodTextColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return colorScheme.primary;
      }
      return colorScheme.onPrimaryContainer;
    }),
    dayPeriodColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return colorScheme.primary.withColorOpacity(0.2);
      }
      return colorScheme.onPrimaryFixed.withColorOpacity(0.2);
    }),
    dayPeriodTextStyle: WidgetStateTextStyle.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return _textTheme(colorScheme).labelSmall!.copyWith(
          fontWeight: FontWeight.w500,
          color: colorScheme.primary,
        );
      }
      return _textTheme(colorScheme).labelSmall!.copyWith(
        fontWeight: FontWeight.w500,
        color: colorScheme.onPrimaryContainer,
      );
    }),
    entryModeIconColor: colorScheme.primary,
    cancelButtonStyle: ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(colorScheme.primary),
      textStyle: WidgetStatePropertyAll(
        _textTheme(
          colorScheme,
        ).labelLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
    ),
    confirmButtonStyle: ButtonStyle(
      foregroundColor: WidgetStatePropertyAll(colorScheme.primary),
      textStyle: WidgetStatePropertyAll(
        _textTheme(
          colorScheme,
        ).labelLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
    ),
  );
}

ScrollbarThemeData _scrollbarThemeData(ColorScheme colorScheme) {
  return ScrollbarThemeData(
    thickness: const WidgetStatePropertyAll(Spacing.xSmall),
    thumbColor: WidgetStatePropertyAll(colorScheme.onSurfaceVariant),
    mainAxisMargin: Spacing.small,
    radius: RadiusValues.xSmall,
    crossAxisMargin: 2,
    interactive: true,
    trackColor: WidgetStatePropertyAll(colorScheme.primaryContainer),
  );
}

PopupMenuThemeData _popupMenuThemeData(ColorScheme colorScheme) {
  return PopupMenuThemeData(
    color: colorScheme.surface,
    elevation: 10,
    surfaceTintColor: colorScheme.surface,
    shadowColor: colorScheme.shadow,
    shape: RoundedRectangleBorder(borderRadius: ShapeBorderRadius.normal),
    position: PopupMenuPosition.under,
  );
}

AppBarTheme _appBarTheme(ColorScheme colorScheme) {
  return AppBarTheme(
    backgroundColor: Colors.transparent,
    foregroundColor: colorScheme.onSurface,
    scrolledUnderElevation: 0,
    centerTitle: true,
    elevation: 0,
    iconTheme: IconThemeData(color: colorScheme.onSurface),
    actionsIconTheme: IconThemeData(color: colorScheme.onSurface),
    titleTextStyle: _textTheme(
      colorScheme,
    ).bodyLarge?.copyWith(color: colorScheme.onSurface),
    systemOverlayStyle: colorScheme.brightness == Brightness.dark
        ? SystemUiOverlayStyle.light
        : SystemUiOverlayStyle.dark,
  );
}

BottomNavigationBarThemeData _bottomNavigationBarThemeData(
    ColorScheme colorScheme,) {
  return BottomNavigationBarThemeData(
    backgroundColor: colorScheme.surface,
    selectedItemColor: colorScheme.primary,
    unselectedItemColor: colorScheme.onSurfaceVariant,
  );
}

CheckboxThemeData? _checkBoxThemeData(ColorScheme colorScheme) {
  return CheckboxThemeData(
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadiusGeometry.circular(4),
    ),
    side: BorderSide(color: colorScheme.outline),

    visualDensity: VisualDensity(
      horizontal: VisualDensity.minimumDensity,
      vertical: VisualDensity.minimumDensity,
    ),
  );
}

ElevatedButtonThemeData _elevatedButtonThemeData(ColorScheme colorScheme) {
  return ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      disabledBackgroundColor: colorScheme.primary.withColorOpacity(0.5),
      disabledForegroundColor: colorScheme.onPrimary,
      textStyle: _textTheme(
        colorScheme,
      ).bodyLarge?.copyWith(color: colorScheme.onPrimary),
      visualDensity: VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
      shape: RoundedRectangleBorder(borderRadius: ShapeBorderRadius.normal),
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.xLarge,
        vertical: Spacing.medium,
      ),
      minimumSize: Size(96, 48),
    ),
  );
}

OutlinedButtonThemeData _outlinedButtonThemeData(ColorScheme colorScheme) {
  return OutlinedButtonThemeData(
    style:
    ElevatedButton.styleFrom(
      foregroundColor: colorScheme.onSurface,
      side: BorderSide(color: colorScheme.primary),
      shape: RoundedRectangleBorder(
        borderRadius: ShapeBorderRadius.medium,
        side: BorderSide(color: colorScheme.primary),
      ),
      textStyle: _textTheme(
        colorScheme,
      ).bodyLarge?.copyWith(color: colorScheme.onSurface),
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.xLarge,
        vertical: Spacing.medium,
      ),
      minimumSize: Size(96, 48),
      visualDensity: VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
    ).copyWith(
      side: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.disabled)) {
          return BorderSide(color: colorScheme.surfaceDim);
        }
        return BorderSide(color: colorScheme.outlineVariant);
      }),
    ),
  );
}

FilledButtonThemeData _filledButtonThemeData(ColorScheme colorScheme) {
  return FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      disabledBackgroundColor: colorScheme.surfaceDim,
      disabledForegroundColor: colorScheme.onSurfaceVariant,
      textStyle: _textTheme(colorScheme).bodyLarge?.copyWith(
        color: colorScheme.onPrimary,
        fontWeight: FontWeight.w700,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: ShapeBorderRadius.medium,
        side: BorderSide(color: colorScheme.outlineVariant),
      ),
      visualDensity: VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: Spacing.xLarge,
        vertical: Spacing.medium,
      ),
      minimumSize: Size(96, 56),
    ),
  );
}

SliderThemeData _sliderTheme(ColorScheme colorScheme) {
  return SliderThemeData(
    trackHeight: 6,

    activeTrackColor: colorScheme.primary,

    inactiveTrackColor: colorScheme.secondary,

    trackShape: RoundedRectSliderTrackShape(),
    inactiveTickMarkColor: colorScheme.onPrimary,
    activeTickMarkColor: colorScheme.onPrimary,
    thumbShape: _FilterSliderThumbShape(
      color: colorScheme.surface,

      borderColor: colorScheme.primary,
    ),

    overlayShape: SliderComponentShape.noOverlay,

    overlayColor: Colors.transparent,
  );
}

class _FilterSliderThumbShape extends SliderComponentShape {
  final Color color;
  final Color borderColor;

  const _FilterSliderThumbShape({
    required this.color,
    required this.borderColor,
  });

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return const Size(26, 26);
  }

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter? labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {
    final Canvas canvas = context.canvas;

    final Paint borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.fill;

    final Paint thumbPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    // Outer circle: 26 x 26
    canvas.drawCircle(center, 13, borderPaint);

    // Inner circle
    canvas.drawCircle(center, 10, thumbPaint);
  }
}

TextButtonThemeData _textButtonThemeData(ColorScheme colorScheme) {
  return TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: colorScheme.onSurface,
      shape: RoundedRectangleBorder(borderRadius: ShapeBorderRadius.xxLarge),
      textStyle: _textTheme(
        colorScheme,
      ).labelMedium?.copyWith(color: colorScheme.primary),
      padding: EdgeInsets.symmetric(
        horizontal: Spacing.small,
        vertical: Spacing.xSmall,
      ),
      visualDensity: VisualDensity(
        horizontal: VisualDensity.minimumDensity,
        vertical: VisualDensity.minimumDensity,
      ),
      minimumSize: Size(0, 38),
    ),
  );
}

InputDecorationTheme _inputDecorationTheme(ColorScheme colorScheme) {
  final border = OutlineInputBorder(
    borderRadius: ShapeBorderRadius.xxLarge,
    borderSide: BorderSide(color: colorScheme.outline, width: 0),
  );

  final iconColor = WidgetStateColor.resolveWith((states) {
    if (states.contains(WidgetState.error)) return colorScheme.error;
    if (states.contains(WidgetState.focused)) return colorScheme.primary;
    return colorScheme.onSurfaceVariant;
  });

  return InputDecorationTheme(
    errorMaxLines: 4,
    hintStyle: _textTheme(colorScheme).bodyLarge?.copyWith(
      fontWeight: FontWeight.w400,
      color: colorScheme.onSurfaceVariant,
    ),
    errorStyle: const TextStyle(
      fontFamily: FontFamily.figtree,
      fontWeight: FontWeight.w500,
    ),
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: Spacing.medium,
    ),
    border: border,
    disabledBorder: border,
    enabledBorder: border,
    focusedBorder: border.copyWith(
      borderSide: BorderSide(color: colorScheme.primary),
    ),
    focusedErrorBorder: border.copyWith(
      borderSide: BorderSide(color: colorScheme.error),
    ),
    errorBorder: border.copyWith(
      borderSide: BorderSide(color: colorScheme.error),
    ),
    suffixIconColor: iconColor,
    prefixIconColor: iconColor,
    fillColor: colorScheme.surfaceContainer,
    filled: true,
    isDense: true,
  );
}

DropdownMenuThemeData _dropdownMenuThemeData(ColorScheme colorScheme) {
  final border = OutlineInputBorder(
    borderRadius: ShapeBorderRadius.medium,
    borderSide: BorderSide(color: colorScheme.outline, width: 1),
  );

  final iconColor = WidgetStateColor.resolveWith((states) {
    if (states.contains(WidgetState.error)) return colorScheme.error;
    if (states.contains(WidgetState.focused)) return colorScheme.primary;
    return colorScheme.onSurfaceVariant;
  });

  return DropdownMenuThemeData(
    textStyle: _textTheme(colorScheme).labelLarge,
    inputDecorationTheme: InputDecorationTheme(
      errorMaxLines: 4,
      hintStyle: _textTheme(colorScheme).labelLarge?.copyWith(
        fontWeight: FontWeight.w500,
        color: colorScheme.onSurfaceVariant,
      ),
      errorStyle: const TextStyle(
        fontFamily: FontFamily.figtree,
        fontWeight: FontWeight.w500,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: Spacing.normal,
        vertical: Spacing.medium,
      ),
      border: border,
      disabledBorder: border,
      enabledBorder: border,
      focusedBorder: border,
      focusedErrorBorder: border,
      errorBorder: border,
      suffixIconColor: iconColor,
      prefixIconColor: iconColor,
      fillColor: colorScheme.surfaceContainer,
      filled: true,
    ),
  );
}
