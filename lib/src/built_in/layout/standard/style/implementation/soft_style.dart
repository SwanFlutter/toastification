import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/style.dart';
import 'package:toastification/src/utils/color_utils.dart';

/// A quietly colored surface with a rounded icon badge and a soft shadow.
class SoftStandardToastStyle extends BaseStandardToastStyle {
  const SoftStandardToastStyle({
    required super.type,
    super.providedValues,
    super.flutterTheme,
  });

  bool get isDark => flutterTheme?.brightness == Brightness.dark;

  @override
  DefaultStyleValues get defaults => DefaultStyleValues(
        primaryColor: type.color.toMaterialColor,
        surfaceLight: Colors.white,
        surfaceDark: const Color(0xFF1C2434),
        padding: const EdgeInsetsDirectional.fromSTEB(14, 14, 10, 14),
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        borderSide: BorderSide.none,
        progressIndicatorStrokeWidth: 3,
      );

  @override
  Color get backgroundColor => providedValues?.surfaceLight ??
      (isDark ? const Color(0xFF232B3B) : const Color(0xFFF7F8FB));

  @override
  Color get foregroundColor => providedValues?.surfaceDark ??
      (isDark ? const Color(0xFFF4F6FB) : defaults.surfaceDark);

  Color get accentColor => providedValues?.primaryColor ?? defaults.primaryColor;

  Color get badgeColor =>
      accentColor.withValues(alpha: isDark ? .22 : .14);

  @override
  Color get iconColor => accentColor;

  @override
  Color get closeIconColor => foregroundColor.withValues(alpha: .38);

  @override
  List<BoxShadow> get boxShadow => [
        BoxShadow(
          color: accentColor.withValues(alpha: isDark ? .16 : .12),
          blurRadius: 24,
          offset: const Offset(0, 10),
        ),
        BoxShadow(
          color: Colors.black.withValues(alpha: isDark ? .22 : .04),
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ];

  @override
  ProgressIndicatorThemeData get defaultProgressIndicatorTheme =>
      ProgressIndicatorThemeData(
        color: accentColor,
        linearMinHeight: progressIndicatorStrokeWidth,
        linearTrackColor: accentColor.withValues(alpha: .16),
        borderRadius: const BorderRadius.all(Radius.circular(99)),
      );
}
