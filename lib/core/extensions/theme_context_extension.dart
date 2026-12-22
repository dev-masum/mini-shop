import 'package:material_ui/material_ui.dart';

import '../theme/app_colors_extension.dart';
import '../theme/app_sizes_extension.dart';

extension ThemeContextX on BuildContext {
  ThemeData get theme => Theme.of(this);
  ColorScheme get colorScheme => theme.colorScheme;
  TextTheme get textTheme => theme.textTheme;
  bool get isDark => theme.brightness == Brightness.dark;

  AppColorsExtension get appColors =>
      theme.extension<AppColorsExtension>() ??
      (isDark ? AppColorsExtension.dark : AppColorsExtension.light);

  AppSizesExtension get appSizes =>
      theme.extension<AppSizesExtension>() ?? AppSizesExtension.regular;
}
