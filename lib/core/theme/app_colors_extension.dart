import 'package:material_ui/material_ui.dart';

class AppColorsExtension extends ThemeExtension<AppColorsExtension> {
  const AppColorsExtension({
    required this.ratingStar,
    required this.discountBadge,
    required this.onDiscountBadge,
    required this.success,
    required this.successContainer,
  });

  final Color ratingStar;
  final Color discountBadge;
  final Color onDiscountBadge;
  final Color success;
  final Color successContainer;

  static const AppColorsExtension light = AppColorsExtension(
    ratingStar: Color(0xFFF59E0B),
    discountBadge: Color(0xFFDC2626),
    onDiscountBadge: Color(0xFFFFFFFF),
    success: Color(0xFF16A34A),
    successContainer: Color(0xFFDCFCE7),
  );

  static const AppColorsExtension dark = AppColorsExtension(
    ratingStar: Color(0xFFFBBF24),
    discountBadge: Color(0xFFEF4444),
    onDiscountBadge: Color(0xFFFFFFFF),
    success: Color(0xFF4ADE80),
    successContainer: Color(0xFF14532D),
  );

  @override
  AppColorsExtension copyWith({
    Color? ratingStar,
    Color? discountBadge,
    Color? onDiscountBadge,
    Color? success,
    Color? successContainer,
  }) {
    return AppColorsExtension(
      ratingStar: ratingStar ?? this.ratingStar,
      discountBadge: discountBadge ?? this.discountBadge,
      onDiscountBadge: onDiscountBadge ?? this.onDiscountBadge,
      success: success ?? this.success,
      successContainer: successContainer ?? this.successContainer,
    );
  }

  @override
  AppColorsExtension lerp(
    covariant ThemeExtension<AppColorsExtension>? other,
    double t,
  ) {
    if (other is! AppColorsExtension) return this;
    return AppColorsExtension(
      ratingStar: Color.lerp(ratingStar, other.ratingStar, t)!,
      discountBadge: Color.lerp(discountBadge, other.discountBadge, t)!,
      onDiscountBadge:
          Color.lerp(onDiscountBadge, other.onDiscountBadge, t)!,
      success: Color.lerp(success, other.success, t)!,
      successContainer:
          Color.lerp(successContainer, other.successContainer, t)!,
    );
  }
}
