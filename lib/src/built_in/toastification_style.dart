/// Defines the visual style of built-in toast notifications.
///
/// The style affects how the toast notification is rendered, including its
/// background, borders, colors, and overall visual presentation.
///
/// Available styles:
/// * [minimal] - A clean, minimalist design with subtle borders
/// * [fillColored] - Full background color based on the toast type
/// * [flatColored] - Combines flat design with type-based colors
/// * [flat] - Modern flat design with neutral colors
/// * [simple] - Basic text-only toast without icons or decorations
/// * [chat] - A conversational bubble layout that follows text direction
/// * [soft] - A tinted surface with a rounded icon badge and a soft shadow
/// * [outline] - A white surface with a colored ring and a circular badge
/// * [aurora] - A soft type-colored wash with a glow and a rounded badge
///
/// Usage example:
/// ```dart
/// toastification.show(
///   title: Text('Hello'),
///   style: ToastificationStyle.flat,
///   type: ToastificationType.success,
/// );
/// ```
enum ToastificationStyle {
  /// A minimalist design with subtle borders and clean appearance
  minimal,

  /// Full colored background based on the toast type (info, success, warning, error)
  fillColored,

  /// Flat design with colors determined by the toast type
  flatColored,

  /// Modern flat design with consistent neutral colors
  flat,

  /// Basic text-only toast without icons or additional styling
  /// Useful for simple message displays
  simple,

  /// A polished message bubble layout with automatic RTL/LTR alignment.
  chat,

  /// An elegant card with a leading accent bar and a tinted icon badge.
  /// The accent bar flips to the right in RTL layouts.
  card,

  /// A frosted-glass surface with backdrop blur and a hairline border.
  glass,

  /// A vivid type-colored gradient with a soft glow shadow.
  gradient,

  /// A softly tinted surface with a rounded icon badge and a gentle shadow.
  soft,

  /// A clean surface with a colored ring and a circular icon badge.
  outline,

  /// A pale type-colored wash with a glow shadow and a rounded icon badge.
  aurora,

  /// An iOS-flavored style rendered with the `cupertino_ui` widget set.
  cupertino,
}
