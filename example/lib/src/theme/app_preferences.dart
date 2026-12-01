import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Theme mode used by the interactive example.
final appThemeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);

/// Text direction used by the interactive example (language switch demo).
final appDirectionProvider = StateProvider<TextDirection>(
  (ref) => TextDirection.ltr,
);
