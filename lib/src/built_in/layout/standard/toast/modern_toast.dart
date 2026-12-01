import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/style/style.dart';
import 'package:toastification/src/built_in/widget/common/close_button.dart';
import 'package:toastification/src/built_in/widget/common/toast_content.dart';
import 'package:toastification/src/utils/toast_theme_utils.dart';

/// Shared layout for the modern badge toasts: icon badge, content, close.
class ModernBadgeToast extends StatelessWidget {
  const ModernBadgeToast({
    super.key,
    required this.badgeColor,
    required this.badgeShape,
    required this.decoration,
    this.title,
    this.description,
    this.icon,
    required this.onCloseTap,
    this.showCloseButton = true,
    this.closeButton = const ToastCloseButton(),
    this.progressBarWidget,
  });

  final Color badgeColor;
  final BoxShape badgeShape;
  final BoxDecoration decoration;
  final Widget? title;
  final Widget? description;
  final Widget? icon;
  final VoidCallback onCloseTap;
  final bool showCloseButton;
  final ToastCloseButton closeButton;
  final Widget? progressBarWidget;

  @override
  Widget build(BuildContext context) {
    final theme = context.toastTheme;
    final style = theme.toastStyle!;

    return Directionality(
      textDirection: theme.direction,
      child: Material(
        color: Colors.transparent,
        child: Container(
          constraints: const BoxConstraints(minHeight: 68),
          decoration: decoration,
          padding: style.padding,
          child: Row(
            children: [
              if (theme.showIcon) ...[
                Container(
                  width: 40,
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: badgeColor,
                    shape: badgeShape,
                    borderRadius: badgeShape == BoxShape.circle
                        ? null
                        : BorderRadius.circular(14),
                  ),
                  child: IconTheme(
                    data: IconThemeData(color: style.iconColor, size: 20),
                    child: icon ?? Icon(style.icon),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: ToastContent(
                  title: title,
                  description: description,
                  progressBarWidget: progressBarWidget,
                ),
              ),
              if (showCloseButton) ...[
                const SizedBox(width: 4),
                ToastCloseButtonHolder(
                  onCloseTap: onCloseTap,
                  showCloseButton: true,
                  toastCloseButton: closeButton,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

BoxDecoration modernSurfaceDecoration(BaseStandardToastStyle style) {
  return BoxDecoration(
    color: style.backgroundColor,
    borderRadius: style.borderRadius,
    border: Border.fromBorderSide(style.borderSide),
    boxShadow: style.boxShadow,
  );
}
