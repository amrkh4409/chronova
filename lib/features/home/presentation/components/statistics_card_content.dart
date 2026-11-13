import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';

class StatisticsCardContent extends StatefulWidget {
  final num data;
  final String label;
  final bool? hours;
  final bool? days;
  final bool? money;
  final bool enableAnimation;
  final Duration animationDuration;

  const StatisticsCardContent({
    super.key,
    required this.data,
    required this.label,
    this.hours,
    this.days,
    this.money,
    this.enableAnimation = true,
    this.animationDuration = const Duration(milliseconds: 2500),
  });

  @override
  State<StatisticsCardContent> createState() => _StatisticsCardContentState();
}

class _StatisticsCardContentState extends State<StatisticsCardContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _countAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.animationDuration,
    );

    _countAnimation = Tween<double>(
      begin: 0,
      end: widget.data.toDouble(),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    if (widget.enableAnimation) {
      _controller.forward();
    } else {
      // لو الأنيميشن متعطل، نوقف الكنترولر على النهاية فورًا
      _controller.value = 1.0;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String get span {
    if (widget.hours == true) return S.current.hour;
    if (widget.days == true) return S.current.day;
    if (widget.money == true) return "EGP";
    return "";
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedBuilder(
          animation: _countAnimation,
          builder: (context, child) {
            final value = _countAnimation.value;
            final displayValue = widget.hours == true
                ? formatDecimalHours(value)
                : (value % 1 == 0
                      ? value.toInt().toString()
                      : value.toStringAsFixed(2));

            return FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.topStart,
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "$displayValue ",
                      style: Theme.of(context).textTheme.headlineLarge
                          ?.copyWith(fontSize: 30, fontWeight: FontWeight.w800),
                    ),
                    if (span.isNotEmpty)
                      TextSpan(
                        text: "/ $span",
                        style: Theme.of(context).textTheme.labelMedium
                            ?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
        Text(widget.label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
