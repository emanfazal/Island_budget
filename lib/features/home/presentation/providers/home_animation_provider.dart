import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:spender/common/animation/animation_util.dart';
import 'package:spender/util/enums/app_enums.dart';

enum HomeAnimationEnum {
  rowOnPageLoadAnimation,
  transactionCard01OnPageLoadAnimation1,
  transactionCard01OnPageLoadAnimation2,
  transactionCard01OnPageLoadAnimation3;
}

class HomeAnimationProvider with ChangeNotifier {
  final animations = <String, AnimationInfo>{};
  bool bottomLineAnim = false;
  void bottomLineAnimSet() {
    bottomLineAnim = false;
    notifyListeners();
    Future.delayed(const Duration(milliseconds: 1000), () {
      bottomLineAnim = true;
      notifyListeners();
    });
  }

  void initAnimations(TickerProvider? vsync) {
    animations.addAll({
      HomeAnimationEnum.rowOnPageLoadAnimation.name: AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.linear,
            delay: 0.0.ms,
            duration: 400.0.ms,
            begin: Offset(0.0, 100.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.linear,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      HomeAnimationEnum.transactionCard01OnPageLoadAnimation1.name:
          AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.linear,
            delay: 0.0.ms,
            duration: 400.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.linear,
            delay: 0.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      HomeAnimationEnum.transactionCard01OnPageLoadAnimation2.name:
          AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.linear,
            delay: 50.0.ms,
            duration: 400.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.linear,
            delay: 50.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
          ),
        ],
      ),
      HomeAnimationEnum.transactionCard01OnPageLoadAnimation3.name:
          AnimationInfo(
        trigger: AnimationTriggerEnum.onPageLoad,
        effectsBuilder: () => [
          MoveEffect(
            curve: Curves.linear,
            delay: 100.0.ms,
            duration: 400.0.ms,
            begin: Offset(100.0, 0.0),
            end: Offset(0.0, 0.0),
          ),
          FadeEffect(
            curve: Curves.linear,
            delay: 100.0.ms,
            duration: 300.0.ms,
            begin: 0.0,
            end: 1.0,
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
