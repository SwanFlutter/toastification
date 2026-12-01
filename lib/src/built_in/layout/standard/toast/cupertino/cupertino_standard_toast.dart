import 'dart:ui';

import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoButton;
import 'package:material_ui/material_ui.dart';
import 'package:toastification/src/built_in/layout/standard/toast/base_standard.dart';
import 'package:toastification/src/built_in/theme/toastification_theme_data.dart';
import 'package:toastification/src/built_in/widget/common/close_button.dart';
import 'package:toastification/src/built_in/widget/common/toast_content.dart';
import 'package:toastification/src/utils/toast_theme_utils.dart';

/// The built-in Cupertino-style toast widget, rendered with widgets from the
/// `cupertino_ui` package.
class CupertinoStandardToastWidget extends StatelessWidget
    implements StandardToastWidget {
  const CupertinoStandardToastWidget({
    super.key,
    this.title,
    this.description,
    this.icon,
    required this.onCloseTap,
    this.showCloseButton = true,
    this.closeButton = const ToastCloseButton(),
    this.progressBarValue,
    this.progressBarWidget,
  });

  final Widget? title;
  final Widget? description;
  final Widget? icon;

  final VoidCallback onCloseTap;
  final bool showCloseButton;
  final ToastCloseButton closeButton;

  final double? progressBarValue;
  final Widget? progressBarWidget;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: context.toastTheme.direction,
      child: IconTheme(
        data: Theme.of(context)
            .primaryIconTheme
            .copyWith(color: context.toastTheme.toastStyle!.iconColor),
        child: buildBody(context.toastTheme),
      ),
    );
  }

  @override
  Widget buildBody(ToastificationThemeData toastTheme) {
    final toastStyle = toastTheme.toastStyle!;

    // Default to an iOS-styled close button unless the caller supplied a
    // custom builder.
    final effectiveCloseButton = closeButton.buttonBuilder != null
        ? closeButton
        : closeButton.copyWith(buttonBuilder: _cupertinoCloseBuilder);

    Widget body = Container(
      constraints: const BoxConstraints(minHeight: 64),
      decoration: BoxDecoration(
        color: toastStyle.blurredBackgroundColor(
          toastTheme.applyBlurEffect,
          toastStyle.backgroundColor,
        ),
        borderRadius: toastStyle.borderRadius,
        border: Border.fromBorderSide(toastStyle.borderSide),
        boxShadow: toastStyle.boxShadow,
      ),
      padding: toastStyle.padding,
      child: Row(
        children: [
          Offstage(
            offstage: !toastTheme.showIcon,
            child: Padding(
              padding: const EdgeInsetsDirectional.only(end: 12),
              child: icon ??
                  Icon(
                    toastStyle.icon,
                    size: 24,
                    color: toastStyle.iconColor,
                  ),
            ),
          ),
          Expanded(
            child: ToastContent(
              title: title,
              description: description,
              progressBarValue: progressBarValue,
              progressBarWidget: progressBarWidget,
            ),
          ),
          const SizedBox(width: 8),
          ToastCloseButtonHolder(
            onCloseTap: onCloseTap,
            showCloseButton: showCloseButton,
            toastCloseButton: effectiveCloseButton,
          ),
        ],
      ),
    );

    if (toastTheme.applyBlurEffect) {
      body = ClipRRect(
        borderRadius: toastStyle.borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
          child: body,
        ),
      );
    }

    return body;
  }
}

Widget _cupertinoCloseBuilder(BuildContext context, VoidCallback onClose) {
  final toastStyle = context.toastTheme.toastStyle!;

  return SizedBox.square(
    dimension: 30,
    child: CupertinoButton(
      onPressed: onClose,
      padding: EdgeInsets.zero,
      minimumSize: const Size(30, 30),
      borderRadius: const BorderRadius.all(Radius.circular(8)),
      child: Icon(
        toastStyle.closeIcon,
        size: 18,
        color: toastStyle.closeIconColor,
      ),
    ),
  );
}
