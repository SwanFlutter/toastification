// ignore_for_file: depend_on_referenced_packages

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

// A minimal placeholder widget so we can build ToastificationItems in tests.
Widget _placeholderBuilder(BuildContext context, ToastificationItem item) {
  return const SizedBox.shrink();
}

void main() {
  group('ToastificationType', () {
    test('predefined types are exposed with expected names', () {
      expect(ToastificationType.info.name, 'info');
      expect(ToastificationType.success.name, 'success');
      expect(ToastificationType.warning.name, 'warning');
      expect(ToastificationType.error.name, 'error');
    });

    test('defaultValues lists all four predefined types', () {
      expect(ToastificationType.defaultValues, hasLength(4));
      expect(
        ToastificationType.defaultValues,
        containsAll([
          ToastificationType.info,
          ToastificationType.success,
          ToastificationType.warning,
          ToastificationType.error,
        ]),
      );
    });

    test('custom factory creates a distinct type', () {
      const custom = ToastificationType.custom(
        'my_type',
        Colors.purple,
        Icons.star,
      );
      expect(custom.name, 'my_type');
      expect(custom.color, Colors.purple);
      expect(custom.icon, Icons.star);
      // It must not collide with the predefined types.
      expect(ToastificationType.defaultValues, isNot(contains(custom)));
    });

    test('== and hashCode are based on name', () {
      const a = ToastificationType.custom('same', Colors.red, Icons.info);
      const b = ToastificationType.custom('same', Colors.blue, Icons.error);
      const different = ToastificationType.custom(
        'other',
        Colors.red,
        Icons.info,
      );

      expect(a, equals(b));
      expect(a.hashCode, b.hashCode);
      expect(a, isNot(equals(different)));
      // Distinct names must have different hash codes in most cases.
      expect(a.hashCode, isNot(different.hashCode));
    });

    test('toString is stable', () {
      expect(ToastificationType.info.toString(), 'ToastificationType.info');
    });
  });

  group('ToastificationConfig', () {
    test('constructor defaults', () {
      const config = ToastificationConfig();
      expect(config.alignment, AlignmentDirectional.topEnd);
      expect(config.itemWidth, 400.0);
      expect(config.clipBehavior, Clip.none);
      expect(config.animationDuration, const Duration(milliseconds: 600));
      expect(config.maxToastLimit, 10);
      expect(config.maxTitleLines, 2);
      expect(config.maxDescriptionLines, 6);
      expect(config.applyMediaQueryViewInsets, isTrue);
    });

    test('copyWith updates only provided fields', () {
      const original = ToastificationConfig();
      final updated = original.copyWith(
        alignment: AlignmentDirectional.bottomStart,
        itemWidth: 300,
        maxToastLimit: 5,
      );

      expect(updated.alignment, AlignmentDirectional.bottomStart);
      expect(updated.itemWidth, 300);
      expect(updated.maxToastLimit, 5);
      // Unspecified fields are preserved.
      expect(updated.clipBehavior, Clip.none);
      expect(updated.animationDuration, const Duration(milliseconds: 600));
      expect(updated.applyMediaQueryViewInsets, isTrue);
    });

    test(
      'copyWith omits maxTitleLines and maxDescriptionLines (known gap)',
      () {
        const original = ToastificationConfig(
          maxTitleLines: 3,
          maxDescriptionLines: 8,
        );
        final updated = original.copyWith(maxToastLimit: 2);

        // The copyWith signature does not accept maxTitleLines/maxDescriptionLines,
        // so they silently fall back to defaults in the new instance.
        expect(updated.maxTitleLines, 2);
        expect(updated.maxDescriptionLines, 6);
      },
    );
  });

  group('ToastificationItem timer', () {
    test('no autoCloseDuration means no timer and init status', () {
      final item = ToastificationItem(
        builder: _placeholderBuilder,
        alignment: Alignment.topRight,
      );
      expect(item.hasTimer, isFalse);
      expect(item.timeStatus, ToastTimeStatus.init);
      expect(item.isStarted, isFalse);
      expect(item.isRunning, isFalse);
      expect(item.originalDuration, isNull);
      expect(item.elapsedDuration, isNull);
    });

    test('autoCloseDuration auto-starts the timer', () {
      fakeAsync((async) {
        final item = ToastificationItem(
          builder: _placeholderBuilder,
          alignment: Alignment.topRight,
          autoCloseDuration: const Duration(seconds: 1),
        );
        expect(item.hasTimer, isTrue);
        expect(item.originalDuration, const Duration(seconds: 1));
        expect(item.timeStatus, ToastTimeStatus.started);
        expect(item.isStarted, isTrue);
        expect(item.isRunning, isTrue);
      });
    });

    test('pause and resume transition status without losing the timer', () {
      fakeAsync((async) {
        final item = ToastificationItem(
          builder: _placeholderBuilder,
          alignment: Alignment.topRight,
          autoCloseDuration: const Duration(seconds: 1),
        );

        item.pause();
        expect(item.timeStatus, ToastTimeStatus.paused);
        expect(item.isStarted, isFalse);
        // Paused still counts as "running" in the current implementation.
        expect(item.isRunning, isTrue);
        expect(item.hasTimer, isTrue);

        item.start();
        expect(item.timeStatus, ToastTimeStatus.started);
        expect(item.isStarted, isTrue);
        expect(item.isRunning, isTrue);
      });
    });

    test('stop transitions to stopped', () {
      fakeAsync((async) {
        final item = ToastificationItem(
          builder: _placeholderBuilder,
          alignment: Alignment.topRight,
          autoCloseDuration: const Duration(seconds: 1),
        );

        item.stop();
        expect(item.timeStatus, ToastTimeStatus.stopped);
        expect(item.isStarted, isFalse);
        expect(item.isRunning, isFalse);
        expect(item.hasTimer, isTrue);
      });
    });

    test('timer completes and fires onAutoCompleteCompleted', () {
      fakeAsync((async) {
        var completed = 0;
        ToastificationItem? completedItem;

        final item = ToastificationItem(
          builder: _placeholderBuilder,
          alignment: Alignment.topRight,
          autoCloseDuration: const Duration(seconds: 2),
          onAutoCompleteCompleted: (holder) {
            completed++;
            completedItem = holder;
          },
        );

        expect(completed, 0);
        // Elapse less than the duration: timer should not fire yet.
        async.elapse(const Duration(seconds: 1));
        expect(completed, 0);

        // Elapse the remaining time: timer completes.
        async.elapse(const Duration(seconds: 1));
        expect(completed, 1);
        expect(completedItem, same(item));
        expect(item.timeStatus, ToastTimeStatus.finished);
      });
    });

    test('stopping before completion prevents auto-close', () {
      fakeAsync((async) {
        var completed = 0;
        final item = ToastificationItem(
          builder: _placeholderBuilder,
          alignment: Alignment.topRight,
          autoCloseDuration: const Duration(seconds: 1),
          onAutoCompleteCompleted: (_) => completed++,
        );

        item.stop();
        async.elapse(const Duration(seconds: 2));
        expect(completed, 0);
      });
    });
  });

  group('defaultMarginBuilder', () {
    testWidgets('returns top/bottom/zero margin based on alignment y', (
      tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Directionality(
            textDirection: TextDirection.ltr,
            child: SizedBox(),
          ),
        ),
      );
      final context = tester.element(find.byType(SizedBox));

      final top = defaultMarginBuilder(context, Alignment.topRight);
      expect(top, const EdgeInsets.only(top: 12));

      final center = defaultMarginBuilder(context, Alignment.center);
      expect(center, EdgeInsets.zero);

      final bottom = defaultMarginBuilder(context, Alignment.bottomCenter);
      expect(bottom, const EdgeInsets.only(bottom: 12));
    });
  });

  group('Cupertino standard style', () {
    test('style factory returns a CupertinoStandardToastStyle', () {
      final style = StandardToastStyleFactory.createStyle(
        style: StandardStyle.cupertino,
        type: ToastificationType.info,
      );
      expect(style, isA<CupertinoStandardToastStyle>());
      expect(style.iconColor, isNotNull);
    });

    test('widget factory returns a CupertinoStandardToastWidget', () {
      final widget = StandardToastWidgetFactory.createStandardToastWidget(
        style: StandardStyle.cupertino,
        onCloseTap: () {},
      );
      expect(widget, isA<CupertinoStandardToastWidget>());
    });
  });
}
