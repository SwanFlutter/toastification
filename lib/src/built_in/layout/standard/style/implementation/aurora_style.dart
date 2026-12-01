import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/style.dart';
import 'package:toastification/src/utils/color_utils.dart';

/// A pale type-colored wash with a glow and a rounded icon badge.
class AuroraStandardToastStyle extends BaseStandardToastStyle {
  const AuroraStandardToastStyle({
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
        borderRadius: const BorderRadius.all(Radius.circular(22)),
        borderSide: BorderSide.none,
        progressIndicatorStrokeWidth: 3,
      );

  @override
  Color get backgroundColor => providedValues?.surfaceLight ??
      (isDark ? const Color(0xFF1B2230) : const Color(0xFFFBFCFE));

  @override
  Color get foregroundColor => providedValues?.surfaceDark ??
      (isDark ? const Color(0xFFF7F8FC) : defaults.surfaceDark);

  Color get accentColor => providedValues?.primaryColor ?? defaults.primaryColor;

  LinearGradient get wash => LinearGradient(
        colors: [
          accentColor.withValues(alpha: isDark ? .28 : .18),
          accentColor.withValues(alpha: isDark ? .08 : .04),
        ],
        begin: AlignmentDirectional.centerStart,
        end: AlignmentDirectional.centerEnd,
      );

  Color get badgeColor =>
      accentColor.withValues(alpha: isDark ? .28 : .16);

  @override
  Color get iconColor => isDark ? Colors.white : accentColor;

  @override
  Color get closeIconColor => foregroundColor.withValues(alpha: .42);

  @override
  List<BoxShadow> get boxShadow => [
        BoxShadow(
          color: accentColor.withValues(alpha: isDark ? .24 : .18),
          blurRadius: 28,
          offset: const Offset(0, 12),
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
