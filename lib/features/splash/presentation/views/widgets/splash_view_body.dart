import 'package:bookly_app/core/utils/constants_manger.dart';
import 'package:bookly_app/core/utils/routes_manager.dart';
import 'package:bookly_app/features/splash/presentation/views/widgets/sliding_logo.dart';
import 'package:bookly_app/features/splash/presentation/views/widgets/sliding_text.dart';
import 'package:flutter/material.dart';

class SplashViewBody extends StatefulWidget {
  const SplashViewBody({super.key});

  @override
  State<SplashViewBody> createState() => _SplashViewBodyState();
}

class _SplashViewBodyState extends State<SplashViewBody>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _slidingAnimationText;
  late Animation<Offset> _slidingAnimationLogo;

  @override
  void initState() {
    super.initState();
    initAnimationSliding();

    navigationToHome();
  }

  // very very very important

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SlidingLogo(slidingAnimationLogo: _slidingAnimationLogo),
        SlidingText(slidingAnimationText: _slidingAnimationText),
      ],
    );
  }

  void navigationToHome() {
    Future.delayed(Duration(seconds: AppConstants.splashDelay), () {
      // ignore: use_build_context_synchronously
      Navigator.pushReplacementNamed(context, Routes.homeView);
    });
  }

  void initAnimationSliding() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: AppConstants.splashDelay),
    );
    _slidingAnimationText = Tween<Offset>(
      begin: Offset(0, 3),
      end: Offset.zero,
    ).animate(_animationController);
    _slidingAnimationLogo = Tween<Offset>(
      begin: Offset(0, -3),
      end: Offset.zero,
    ).animate(_animationController);

    _animationController.forward();
  }
}
