import 'package:cupertino_ui/cupertino_ui.dart'
    show CupertinoColors, CupertinoIcons;
import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/style.dart';
import 'package:toastification/src/utils/color_utils.dart';

/// An iOS-flavored toast style, rendered from the `cupertino_ui` widget set.
///
/// It uses Apple's system palette (`CupertinoColors`) for surfaces, an
/// iOS-style corner radius, and a soft elevated shadow. The close button uses
/// a [CupertinoButton] (see [CupertinoStandardToastWidget]).
class CupertinoStandardToastStyle extends BaseStandardToastStyle {
  const CupertinoStandardToastStyle({
    required super.type,
    super.providedValues,
    super.flutterTheme,
  });

  @override
  DefaultStyleValues get defaults {
    final isDark = flutterTheme?.brightness == Brightness.dark;

    return DefaultStyleValues(
      primaryColor: type.color.toMaterialColor,
      surfaceLight: isDark
          ? CupertinoColors.secondarySystemBackground
          : CupertinoColors.systemBackground,
      surfaceDark: isDark ? CupertinoColors.label : CupertinoColors.black,
      borderSide: const BorderSide(color: Color(0x16000000)),
      borderRadius: const BorderRadius.all(Radius.circular(10)),
    );
  }

  @override
  Color get iconColor => providedValues?.primaryColor ?? defaults.primaryColor;

  @override
  IconData get closeIcon => CupertinoIcons.xmark;

  @override
  List<BoxShadow> get boxShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.12),
          blurRadius: 20,
          offset: const Offset(0, 8),
        ),
      ];
}
