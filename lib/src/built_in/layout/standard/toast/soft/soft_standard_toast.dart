import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/implementation/soft_style.dart';
import 'package:toastification/src/built_in/layout/standard/toast/modern_toast.dart';
import 'package:toastification/src/built_in/widget/common/close_button.dart';
import 'package:toastification/src/utils/toast_theme_utils.dart';

/// A quietly tinted toast with a rounded icon badge.
class SoftStandardToastWidget extends StatelessWidget {
  const SoftStandardToastWidget({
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
    final style = context.toastTheme.toastStyle! as SoftStandardToastStyle;

    return ModernBadgeToast(
      badgeColor: style.badgeColor,
      badgeShape: BoxShape.rectangle,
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
