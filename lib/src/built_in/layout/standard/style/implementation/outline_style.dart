import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/style.dart';
import 'package:toastification/src/utils/color_utils.dart';

/// A clean surface framed by a colored ring, with a circular icon badge.
class OutlineStandardToastStyle extends BaseStandardToastStyle {
  const OutlineStandardToastStyle({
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
        padding: const EdgeInsetsDirectional.fromSTEB(14, 13, 10, 13),
        borderRadius: const BorderRadius.all(Radius.circular(18)),
        borderSide: BorderSide.none,
        progressIndicatorStrokeWidth: 3,
      );

  @override
  Color get backgroundColor => providedValues?.surfaceLight ??
      (isDark ? const Color(0xFF1B2230) : Colors.white);

  @override
  Color get foregroundColor => providedValues?.surfaceDark ??
      (isDark ? const Color(0xFFF4F6FB) : defaults.surfaceDark);

  Color get accentColor => providedValues?.primaryColor ?? defaults.primaryColor;

  @override
  BorderSide get borderSide =>
      providedValues?.borderSide ??
      BorderSide(
        color: accentColor.withValues(alpha: isDark ? .55 : .7),
        width: 1.4,
      );

  Color get badgeColor => accentColor;

  @override
  Color get iconColor => Colors.white;

  @override
  Color get closeIconColor => foregroundColor.withValues(alpha: .4);

  @override
  List<BoxShadow> get boxShadow => [
        BoxShadow(
          color: accentColor.withValues(alpha: isDark ? .18 : .14),
          blurRadius: 18,
          offset: const Offset(0, 8),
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
