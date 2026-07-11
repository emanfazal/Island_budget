import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:spender/util/enums/app_enums.dart';

/// Defines when the animation should trigger.

/// Encapsulates animation configuration and control.
class AnimationInfo {
  AnimationInfo({
    required this.trigger,
    required this.effectsBuilder,
    this.loop = false,
    this.reverse = false,
    this.applyInitialState = true,
  });

  final AnimationTriggerEnum trigger;
  final List<Effect<dynamic>> Function()? effectsBuilder;
  final bool applyInitialState;
  final bool loop;
  final bool reverse;
  late AnimationController controller;

  List<Effect<dynamic>>? _effects;
  List<Effect<dynamic>> get effects => _effects ??= effectsBuilder!();

  void maybeUpdateEffects(List<Effect<dynamic>>? updatedEffects) {
    if (updatedEffects != null) {
      _effects = updatedEffects;
    }
  }
}

/// Creates an [AnimationController] for the given [AnimationInfo].
void createAnimation(AnimationInfo animation, TickerProvider vsync) {
  animation.controller = AnimationController(vsync: vsync);
}

/// Initializes animation controllers for a list of [AnimationInfo] objects.
void setupAnimations(Iterable<AnimationInfo> animations, TickerProvider vsync) {
  for (final animation in animations) {
    createAnimation(animation, vsync);
  }
}

/// Extension methods for applying animations to widgets.
extension AnimatedWidgetExtension on Widget {
  /// Animates the widget when the page loads.
  Widget animateOnPageLoad(
    AnimationInfo animationInfo, {
    List<Effect<dynamic>>? effects,
  }) {
    animationInfo.maybeUpdateEffects(effects);

    return Animate(
      effects: animationInfo.effects,
      child: this,
      onPlay: (controller) {
        if (animationInfo.loop) {
          controller.repeat(reverse: animationInfo.reverse);
        }
      },
      onComplete: (controller) {
        if (!animationInfo.loop && animationInfo.reverse) {
          controller.reverse();
        }
      },
    );
  }

  /// Animates the widget when a specific action is triggered.
  Widget animateOnActionTrigger(
    AnimationInfo animationInfo, {
    List<Effect<dynamic>>? effects,
    bool hasBeenTriggered = false,
  }) {
    animationInfo.maybeUpdateEffects(effects);

    if (hasBeenTriggered || animationInfo.applyInitialState) {
      return Animate(
        controller: animationInfo.controller,
        autoPlay: false,
        effects: animationInfo.effects,
        child: this,
      );
    }

    return this;
  }
}

/// A custom effect that tilts the widget in 3D space.
class TiltEffect extends Effect<Offset> {
  const TiltEffect({
    super.delay,
    super.duration,
    super.curve,
    Offset? begin,
    Offset? end,
  }) : super(
          begin: begin ?? const Offset(0.0, 0.0),
          end: end ?? const Offset(0.0, 0.0),
        );

  @override
  Widget build(
    BuildContext context,
    Widget child,
    AnimationController controller,
    EffectEntry entry,
  ) {
    final animation = buildAnimation(controller, entry);

    return getOptimizedBuilder<Offset>(
      animation: animation,
      builder: (_, __) => Transform(
        transform: Matrix4.identity()
          ..setEntry(3, 2, 0.001)
          ..rotateX(animation.value.dx)
          ..rotateY(animation.value.dy),
        alignment: Alignment.center,
        child: child,
      ),
    );
  }
}
