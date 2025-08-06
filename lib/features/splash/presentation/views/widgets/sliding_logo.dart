import 'package:bookly_app/core/utils/assets_manager.dart';
import 'package:flutter/material.dart';

class SlidingLogo extends StatelessWidget {
  const SlidingLogo({
    super.key,
    required Animation<Offset> slidingAnimationLogo,
  }) : _slidingAnimationLogo = slidingAnimationLogo;

  final Animation<Offset> _slidingAnimationLogo;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _slidingAnimationLogo,
      builder: (BuildContext context, _) {
        return SlideTransition(
          position: _slidingAnimationLogo,
          child: Image(image: AssetImage(ImagesManager.logo)),
        );
      },
    );
  }
}
