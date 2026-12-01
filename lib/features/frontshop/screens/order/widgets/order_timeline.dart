import 'package:easyriz/utils/constants/colors.dart';
import 'package:easyriz/utils/constants/enums.dart';
import 'package:flutter/material.dart';

class EasyROrderTimeline extends StatelessWidget {
  const EasyROrderTimeline({super.key, required this.status});

  final OrderStatus status;

  static const _steps = [
    OrderStatus.pending,
    OrderStatus.processing,
    OrderStatus.shipped,
    OrderStatus.delivered,
  ];

  @override
  Widget build(BuildContext context) {
    final isCancelled = status == OrderStatus.cancelled;
    final steps = isCancelled ? [..._steps, OrderStatus.cancelled] : _steps;
    final currentIndex = steps.indexOf(status);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: List.generate(steps.length * 2 - 1, (i) {
            if (i.isOdd) {
              // Connector line between steps
              final leftStepIndex = i ~/ 2;
              final done = currentIndex > leftStepIndex;
              return Expanded(
                child: Container(
                  height: 2,
                  color: done
                      ? (isCancelled && leftStepIndex == steps.length - 2
                          ? EasyRColors.error
                          : EasyRColors.primary)
                      : EasyRColors.grey,
                ),
              );
            }

            final stepIndex = i ~/ 2;
            final step = steps[stepIndex];
            final isDone = currentIndex > stepIndex;
            final isCurrent = currentIndex == stepIndex;
            final cancelled = isCancelled && step == OrderStatus.cancelled;

            final color = cancelled
                ? EasyRColors.error
                : (isDone || isCurrent ? EasyRColors.primary : EasyRColors.grey);

            return _StepDot(
              isDone: isDone,
              isCurrent: isCurrent,
              color: color,
            );
          }),
        ),
        const SizedBox(height: 6),
        Row(
          children: List.generate(steps.length * 2 - 1, (i) {
            if (i.isOdd) return const Expanded(child: SizedBox.shrink());
            final stepIndex = i ~/ 2;
            final step = steps[stepIndex];
            final isDone = currentIndex > stepIndex;
            final isCurrent = currentIndex == stepIndex;
            final cancelled = isCancelled && step == OrderStatus.cancelled;

            final labelColor = cancelled
                ? EasyRColors.error
                : (isDone || isCurrent
                    ? Theme.of(context).colorScheme.onSurface
                    : EasyRColors.grey);

            return Expanded(
              child: Text(
                _label(step),
                textAlign: stepIndex == 0
                    ? TextAlign.start
                    : stepIndex == steps.length - 1
                        ? TextAlign.end
                        : TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall!.copyWith(
                      color: labelColor,
                      fontWeight:
                          isCurrent ? FontWeight.bold : FontWeight.normal,
                    ),
              ),
            );
          }),
        ),
      ],
    );
  }

  String _label(OrderStatus s) {
    switch (s) {
      case OrderStatus.pending:
        return 'Pending';
      case OrderStatus.processing:
        return 'Processing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.delivered:
        return 'Delivered';
      case OrderStatus.cancelled:
        return 'Cancelled';
    }
  }
}

class _StepDot extends StatelessWidget {
  const _StepDot({
    required this.isDone,
    required this.isCurrent,
    required this.color,
  });

  final bool isDone;
  final bool isCurrent;
  final Color color;

  @override
  Widget build(BuildContext context) {
    if (isDone) {
      return Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        child: const Icon(Icons.check, size: 12, color: Colors.white),
      );
    }
    if (isCurrent) {
      return Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 3),
          color: color.withValues(alpha: 0.15),
        ),
      );
    }
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: color, width: 2),
      ),
    );
  }
}
