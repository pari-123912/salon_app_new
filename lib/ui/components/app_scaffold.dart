import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:salon_booking_app/core/core.dart';

class AppScaffold extends StatelessWidget {
  final Widget body;
  final Color? backgroundColor;
  final Widget? bottomNavigationBar;
  final PreferredSizeWidget? appBar;
  final bool? extendBody;
  final Widget? floatingActionButton;
  final bool? extendBodyBehindAppBar;

  const AppScaffold({
    super.key,
    required this.body,
    this.backgroundColor,
    this.bottomNavigationBar,
    this.appBar,
    this.extendBody,
    this.floatingActionButton,
    this.extendBodyBehindAppBar,
  });

  @override
  Widget build(BuildContext context) {
    final width = context.width;
    final height = context.height;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Stack(
        children: [Container(height: context.height, width: context.width, color: context.colorScheme.surface),
          Positioned(
            top: -180,
            left: -width * 0.6,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
              child: Container(
                height: width * 0.8,
                width: width * 0.9,
                decoration: BoxDecoration(
                  color: Color(0xFFFBE6D1),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Positioned(
            top: -120,
            right: -width * 0.6,
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 40, sigmaY: 40),
              child: Container(
                height: width * 0.8,
                width: width * 0.9,
                decoration: BoxDecoration(
                  color: Color(0xFFF5DDE8),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Scaffold(
              backgroundColor: Colors.transparent,
              appBar: appBar,
              body: body,
              extendBodyBehindAppBar: extendBodyBehindAppBar ?? false,
              bottomNavigationBar: bottomNavigationBar,
              extendBody: extendBody ?? false,
              floatingActionButton: floatingActionButton,
            ),
          ),
        ],
      ),
    );
  }
}
