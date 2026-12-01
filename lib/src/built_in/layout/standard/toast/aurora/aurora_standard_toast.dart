import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/implementation/aurora_style.dart';
import 'package:toastification/src/built_in/layout/standard/toast/modern_toast.dart';
import 'package:toastification/src/built_in/widget/common/close_button.dart';
import 'package:toastification/src/utils/toast_theme_utils.dart';

/// A pale color-wash toast with a glow and a rounded icon badge.
class AuroraStandardToastWidget extends StatelessWidget {
  const AuroraStandardToastWidget({
    super.key,
    this.title,
    this.description,
    this.icon,
    required this.onCloseTap,
    this.showCloseButton = true,
    this.closeButton = const ToastCloseButton(),
    this.progressBarWidget,
  });

  final Widget? title;
  final Widget? description;
  final Widget? icon;
  final VoidCallback onCloseTap;
  final bool showCloseButton;
  final ToastCloseButton closeButton;
  final Widget? progressBarWidget;

  @override
  Widget build(BuildContext context) {
    final style = context.toastTheme.toastStyle! as AuroraStandardToastStyle;

    return ModernBadgeToast(
      badgeColor: style.badgeColor,
      badgeShape: BoxShape.rectangle,
      decoration: BoxDecoration(
        gradient: style.wash,
        borderRadius: style.borderRadius,
        border: Border.all(
          color: style.accentColor.withValues(alpha: style.isDark ? .28 : .16),
        ),
        boxShadow: style.boxShadow,
      ),
      title: title,
      description: description,
      icon: icon,
      onCloseTap: onCloseTap,
      showCloseButton: showCloseButton,
      closeButton: closeButton,
      progressBarWidget: progressBarWidget,
    );
  }
}
