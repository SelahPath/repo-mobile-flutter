import 'dart:ui';
import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/spacing.dart';

class GlassCard extends StatelessWidget {
  const GlassCard({
    super.key,
    required this.child,
    this.radius = kRadiusLG,
    this.padding,
    this.border,
    this.gradient,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;
  final Border? border;
  final Gradient? gradient;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: kBlurGlass, sigmaY: kBlurGlass),
        child: Container(
          decoration: BoxDecoration(
            color: kColorGlassFill,
            borderRadius: BorderRadius.circular(radius),
            border: border ??
                Border.all(color: kColorGlassBorder, width: 1.0),
            gradient: gradient ?? kGradientGlass,
          ),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

class GlassCardGold extends StatelessWidget {
  const GlassCardGold({
    super.key,
    required this.child,
    this.radius = kRadiusLG,
    this.padding,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: kBlurGlass, sigmaY: kBlurGlass),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: kColorAccent.withOpacity(0.35),
              width: 1.0,
            ),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0x1AF5A623), Color(0x05F5A623)],
            ),
          ),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}

class GlassCardIndigo extends StatelessWidget {
  const GlassCardIndigo({
    super.key,
    required this.child,
    this.radius = kRadiusLG,
    this.padding,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: kBlurGlass, sigmaY: kBlurGlass),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: kColorPrimary.withOpacity(0.35),
              width: 1.0,
            ),
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0x1A7C5CFC), Color(0x057C5CFC)],
            ),
          ),
          padding: padding,
          child: child,
        ),
      ),
    );
  }
}
