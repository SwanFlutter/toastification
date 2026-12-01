import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

const _primary = Color(0xff3F5EFF);
const _onPrimary = Color(0xffFFFFFF);
const _onPrimaryContainer = Color(0xff303030);
const _secondary = Color(0xffFFCE51);
const _onSecondary = Color(0xff474648);
const _surface = Color(0xffffffff);
const _onSurface = Color(0xff000000);
const _surfaceHigh = Color(0xffF4F6F8);
const _error = Color(0xffFF5740);
const _onError = Color(0xffffffff);

// border color
const _outline = Color(0xffF2F2F2);

const _tagBackgroundColor = Color(0x194BAE43);
const _tagTextColor = Color(0xff309528);

const _switchActiveColor = _primary;
const _switchInActiveColor = Color(0xffC5CCD7);

const _cardColor = Color(0xffEDF1F5);
const _cardBorderColor = Color(0xffEBEBEB);

const plusJakartaDisplayName = 'PlusJakartaDisplay';

final lightInterTheme = _themeBuilder();
final lightJakartaTheme = _themeBuilder(useInterFont: false);

ThemeData _themeBuilder({bool useInterFont = true}) {
  final scheme = ColorScheme.fromSeed(
    seedColor: _primary,
    primary: _primary,
    onPrimary: _onPrimary,
    onPrimaryContainer: _onPrimaryContainer,
    secondary: _secondary,
    onSecondary: _onSecondary,
    tertiary: _tagBackgroundColor,
    onTertiary: _tagTextColor,
    surface: _surface,
    onSurface: _onSurface,
    surfaceContainerHigh: _surfaceHigh,
    surfaceContainerHighest: _cardColor,
    onSurfaceVariant: _cardBorderColor,
    error: _error,
    onError: _onError,
    outline: _outline,
  );

  final TextTheme textTheme;

  if (useInterFont) {
    textTheme = GoogleFonts.interTextTheme().apply(
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    ) as TextTheme;
  } else {
    textTheme = ThemeData.light(useMaterial3: true).textTheme.apply(
      fontFamily: 'PlusJakartaDisplay',
      bodyColor: scheme.onSurface,
      displayColor: scheme.onSurface,
    );
  }

  final buttonText = _buttonText(textTheme.labelLarge);

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    dividerColor: scheme.outline,
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.all(_switchActiveColor),
      trackColor: WidgetStateProperty.all(_switchInActiveColor),
      splashRadius: 16,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    ),
    disabledColor: _switchInActiveColor,
    textTheme: textTheme,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(80, 48),
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        textStyle: buttonText,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
          side: BorderSide(width: 1, color: Colors.black12),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(80, 48),
        backgroundColor: scheme.surfaceContainerHigh,
        foregroundColor: scheme.onSurface,
        textStyle: buttonText,
        elevation: 0,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(80, 48),
        backgroundColor: scheme.surface,
        foregroundColor: scheme.onSurface,
        textStyle: buttonText,
        elevation: 0,
        side: BorderSide(
          width: 1,
          color: scheme.onSurface.withValues(alpha: .1),
        ),
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(12)),
        ),
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        foregroundColor: scheme.onPrimaryContainer,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        maximumSize: const Size(36, 36),
        minimumSize: const Size(36, 36),
        padding: const EdgeInsets.all(0),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.symmetric(vertical: 15, horizontal: 16),
      hintStyle: textTheme.bodyMedium?.copyWith(
        color: scheme.onSurface.withValues(alpha: .5),
        fontWeight: FontWeight.w400,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(width: 1),
      ),
    ),
    cardTheme: CardThemeData(
      color: scheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: scheme.onSurfaceVariant, width: 1),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
    ),
  );
}

TextStyle _buttonText(TextStyle? base) {
  final resolved = base ?? const TextStyle();
  return TextStyle(
    inherit: false,
    fontFamily: resolved.fontFamily,
    fontFamilyFallback: resolved.fontFamilyFallback,
    fontSize: resolved.fontSize ?? 14,
    fontWeight: FontWeight.w500,
    letterSpacing: resolved.letterSpacing ?? 0.1,
    height: resolved.height ?? 1.4,
    leadingDistribution: TextLeadingDistribution.even,
  );
}

final darkTheme = () {
  final textTheme = ThemeData.dark().textTheme.apply(
    fontFamily: plusJakartaDisplayName,
    bodyColor: const Color(0xFFE8ECF5),
    displayColor: const Color(0xFFF5F7FC),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primary,
      brightness: Brightness.dark,
      surface: const Color(0xFF111722),
      primary: const Color(0xFF8EA0FF),
      secondary: _secondary,
    ),
    scaffoldBackgroundColor: const Color(0xFF111722),
    dividerColor: const Color(0xFF303B4C),
    textTheme: textTheme,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        textStyle: _buttonText(textTheme.labelLarge),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(textStyle: _buttonText(textTheme.labelLarge)),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        textStyle: _buttonText(textTheme.labelLarge),
      ),
    ),
    cardTheme: CardThemeData(
      color: const Color(0xFF1A2230),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: const BorderSide(color: Color(0xFF303B4C)),
      ),
      elevation: 0,
      margin: EdgeInsets.zero,
    ),
    elevatedButtonTheme: const ElevatedButtonThemeData(
      style: ButtonStyle(shape: WidgetStatePropertyAll(StadiumBorder())),
    ),
  );
}();
