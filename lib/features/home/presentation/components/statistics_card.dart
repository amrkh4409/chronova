import 'package:chronova/features/home/presentation/components/statistics_card_content.dart';
import 'package:flutter/material.dart';

class StatisticsCard extends StatelessWidget {
  final List<StatisticsCardContent> items;
  final double? height;
  final double spacing;
  final EdgeInsetsGeometry? padding;
  final bool boarder;
  final Color? backgroundColor;
  final Duration animationDuration;
  final bool enableAnimation;

  const StatisticsCard({
    super.key,
    required this.items,
    this.spacing = 25,
    this.animationDuration = const Duration(milliseconds: 1500),
    this.enableAnimation = true,
    this.backgroundColor,
    this.boarder = false,
    this.height,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding:
          padding ?? const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      height: height,

      decoration: BoxDecoration(
        color: backgroundColor ?? Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: boarder
            ? Border.all(
                width: 1,
                color: Theme.of(context).colorScheme.primary,
                style: BorderStyle.solid,
                strokeAlign: BorderSide.strokeAlignInside,
              )
            : Border.all(width: 1, color: Colors.transparent),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          for (int i = 0; i < items.length; i++) ...[
            enableAnimation
                ? _AnimatedItem(
                    delay: Duration(milliseconds: 100 * i),
                    duration: animationDuration,
                    child: items[i],
                  )
                : items[i],
            if (i != items.length - 1) SizedBox(height: spacing),
          ],
        ],
      ),
    );
  }
}

class _AnimatedItem extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;

  const _AnimatedItem({
    required this.child,
    required this.delay,
    required this.duration,
  });

  @override
  State<_AnimatedItem> createState() => _AnimatedItemState();
}

class _AnimatedItemState extends State<_AnimatedItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this, duration: widget.duration);

    _opacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.2),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
