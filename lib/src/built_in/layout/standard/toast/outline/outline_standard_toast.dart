import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/implementation/outline_style.dart';
import 'package:toastification/src/built_in/layout/standard/toast/modern_toast.dart';
import 'package:toastification/src/built_in/widget/common/close_button.dart';
import 'package:toastification/src/utils/toast_theme_utils.dart';

/// A clean toast framed by a colored ring and a filled circular icon badge.
class OutlineStandardToastWidget extends StatelessWidget {
  const OutlineStandardToastWidget({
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
    final style = context.toastTheme.toastStyle! as OutlineStandardToastStyle;

    return ModernBadgeToast(
      badgeColor: style.badgeColor,
      badgeShape: BoxShape.circle,
      decoration: modernSurfaceDecoration(style),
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
