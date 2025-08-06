import 'package:bookly_app/core/utils/color_manager.dart';
import 'package:bookly_app/core/utils/styles_managers.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class BookRating extends StatelessWidget {
  const BookRating({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(FontAwesomeIcons.solidStar, color: ColorManager.yellow),
        SizedBox(width: 10),
        Text('4.8', style: StylesManager.getTextStyle16()),
        SizedBox(width: 10),
        Text(
          '(2889)',
          style: StylesManager.getTextStyle16().copyWith(
            color: ColorManager.gray,
          ),
        ),
      ],
    );
  }
}
