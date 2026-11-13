import 'package:flutter/material.dart';

class AnimatedListChildren extends StatefulWidget {
  final List<Widget> children;
  final Duration delay;
  final Duration duration;
  final double gap;

  const AnimatedListChildren({
    super.key,
    required this.children,
    this.delay = const Duration(milliseconds: 300),
    this.duration = const Duration(milliseconds: 600),
    this.gap = 12.0,
  });

  @override
  State<AnimatedListChildren> createState() => _AnimatedListChildrenState();
}

class _AnimatedListChildrenState extends State<AnimatedListChildren>
    with TickerProviderStateMixin {
  late final List<AnimationController> _controllers;
  late final List<Animation<double>> _fadeAnimations;
  late final List<Animation<Offset>> _slideAnimations;

  @override
  void initState() {
    super.initState();

    _controllers = List.generate(
      widget.children.length,
      (index) => AnimationController(
        vsync: this,
        duration: widget.duration,
      ),
    );

    _fadeAnimations = _controllers
        .map((controller) => Tween<double>(begin: 0, end: 1)
            .animate(CurvedAnimation(parent: controller, curve: Curves.easeOut)))
        .toList();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    // تحديد الاتجاه بناءً على اللغة (RTL/LTR)
    final isRTL = Directionality.of(context) == TextDirection.rtl;
    final beginOffset = Offset(isRTL ? 0.3 : -0.3, 0);

    _slideAnimations = _controllers
        .map((controller) => Tween<Offset>(
              begin: beginOffset,
              end: Offset.zero,
            ).animate(
                CurvedAnimation(parent: controller, curve: Curves.easeOut)))
        .toList();

    _runAnimations();
  }

  Future<void> _runAnimations() async {
    for (int i = 0; i < _controllers.length; i++) {
      Future.delayed(widget.delay * i, () {
        if (mounted) _controllers[i].forward();
      });
    }
  }

  @override
  void dispose() {
    for (var controller in _controllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(widget.children.length * 2 - 1, (index) {
        if (index.isOdd) return SizedBox(height: widget.gap);
        final itemIndex = index ~/ 2;

        return FadeTransition(
          opacity: _fadeAnimations[itemIndex],
          child: SlideTransition(
            position: _slideAnimations[itemIndex],
            child: widget.children[itemIndex],
          ),
        );
      }),
    );
  }
}
