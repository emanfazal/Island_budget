import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:spender/common/animation/animation_util.dart';
import 'package:spender/util/enums/app_enums.dart';

enum WelcomeAnimationEnum {
  socialSignInOnPageLoadAnimation1,
  socialSignInOnPageLoadAnimation2,
  containerOnPageLoadAnimation1,
  containerOnPageLoadAnimation2;
}

class WelcomeAnimationProvider with ChangeNotifier {
  final animations = <String, AnimationInfo>{};

  void initAnimations(TickerProvider? vsync) {
    animations.addAll({
      WelcomeAnimationEnum.socialSignInOnPageLoadAnimation1.name: AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: const Offset(0.0, 60.0),
            end: Offset.zero,
          ),
        ],
      ),
      WelcomeAnimationEnum.socialSignInOnPageLoadAnimation2.name: AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 50.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 50.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.0, 60.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      WelcomeAnimationEnum.containerOnPageLoadAnimation1.name: AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 150.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.0, 60.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
      WelcomeAnimationEnum.containerOnPageLoadAnimation2.name: AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          FadeEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
          MoveEffect(
            curve: Curves.easeInOut,
            delay: 100.0.ms,
            duration: 300.0.ms,
            begin: Offset(0.0, 60.0),
            end: Offset(0.0, 0.0),
          ),
        ],
      ),
    });

    notifyListeners();
    if (vsync != null) {
      setupAnimations(animations.values, vsync);
    }
  }
}
