import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

class AppSizesExtension extends ThemeExtension<AppSizesExtension> {
  const AppSizesExtension({
    required this.xs,
    required this.sm,
    required this.md,
    required this.lg,
    required this.xl,
    required this.radiusSm,
    required this.radiusMd,
    required this.radiusLg,
    required this.radiusPill,
    required this.buttonHeight,
    required this.gridMainAxisExtent,
    required this.cartThumbnail,
    required this.galleryHeight,
  });

  final double xs;
  final double sm;
  final double md;
  final double lg;
  final double xl;

  final double radiusSm;
  final double radiusMd;
  final double radiusLg;
  final double radiusPill;

  final double buttonHeight;
  final double gridMainAxisExtent;
  final double cartThumbnail;
  final double galleryHeight;

  static const AppSizesExtension regular = AppSizesExtension(
    xs: 4,
    sm: 8,
    md: 12,
    lg: 16,
    xl: 24,
    radiusSm: 6,
    radiusMd: 12,
    radiusLg: 14,
    radiusPill: 20,
    buttonHeight: 48,
    gridMainAxisExtent: 256,
    cartThumbnail: 82,
    galleryHeight: 320,
  );

  @override
  AppSizesExtension copyWith({
    double? xs,
    double? sm,
    double? md,
    double? lg,
    double? xl,
    double? radiusSm,
    double? radiusMd,
    double? radiusLg,
    double? radiusPill,
    double? buttonHeight,
    double? gridMainAxisExtent,
    double? cartThumbnail,
    double? galleryHeight,
  }) {
    return AppSizesExtension(
      xs: xs ?? this.xs,
      sm: sm ?? this.sm,
      md: md ?? this.md,
      lg: lg ?? this.lg,
      xl: xl ?? this.xl,
      radiusSm: radiusSm ?? this.radiusSm,
      radiusMd: radiusMd ?? this.radiusMd,
      radiusLg: radiusLg ?? this.radiusLg,
      radiusPill: radiusPill ?? this.radiusPill,
      buttonHeight: buttonHeight ?? this.buttonHeight,
      gridMainAxisExtent: gridMainAxisExtent ?? this.gridMainAxisExtent,
      cartThumbnail: cartThumbnail ?? this.cartThumbnail,
      galleryHeight: galleryHeight ?? this.galleryHeight,
    );
  }

  @override
  AppSizesExtension lerp(
    covariant ThemeExtension<AppSizesExtension>? other,
    double t,
  ) {
    if (other is! AppSizesExtension) return this;
    return AppSizesExtension(
      xs: lerpDouble(xs, other.xs, t)!,
      sm: lerpDouble(sm, other.sm, t)!,
      md: lerpDouble(md, other.md, t)!,
      lg: lerpDouble(lg, other.lg, t)!,
      xl: lerpDouble(xl, other.xl, t)!,
      radiusSm: lerpDouble(radiusSm, other.radiusSm, t)!,
      radiusMd: lerpDouble(radiusMd, other.radiusMd, t)!,
      radiusLg: lerpDouble(radiusLg, other.radiusLg, t)!,
      radiusPill: lerpDouble(radiusPill, other.radiusPill, t)!,
      buttonHeight: lerpDouble(buttonHeight, other.buttonHeight, t)!,
      gridMainAxisExtent:
          lerpDouble(gridMainAxisExtent, other.gridMainAxisExtent, t)!,
      cartThumbnail: lerpDouble(cartThumbnail, other.cartThumbnail, t)!,
      galleryHeight: lerpDouble(galleryHeight, other.galleryHeight, t)!,
    );
  }
}
