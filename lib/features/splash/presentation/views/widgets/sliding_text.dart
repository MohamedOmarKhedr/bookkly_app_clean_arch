import 'package:bookly_app/core/utils/strings_managers.dart';
import 'package:bookly_app/core/utils/styles_managers.dart';
import 'package:flutter/material.dart';

class SlidingText extends StatelessWidget {
  const SlidingText({
    super.key,
    required Animation<Offset> slidingAnimationText,
  }) : _slidingAnimationText = slidingAnimationText;

  final Animation<Offset> _slidingAnimationText;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _slidingAnimationText,
      builder: (BuildContext context, _) {
        return SlideTransition(
          position: _slidingAnimationText,
          child: Text(
            StringsManager.readFreeBooks,
            textAlign: TextAlign.center,
            style: StylesManager.getTextStyle18(),
          ),
        );
      },
    );
  }
}
