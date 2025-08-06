import 'package:bookly_app/core/utils/constants_manger.dart';
import 'package:bookly_app/core/utils/font_manager.dart';
import 'package:flutter/material.dart';

TextStyle _getTextStyle({
  required double fontSize,
  required FontWeight fontWeight,
  required Color color,
}) {
  return TextStyle(fontSize: fontSize, fontWeight: fontWeight, color: color);
}

class StylesManager {
  static TextStyle getTextStyle14() {
    return TextStyle(fontSize: 14, fontWeight: FontWeight.normal);
  }

  static TextStyle getTextStyle16() {
    return TextStyle(fontSize: 16, fontWeight: FontWeight.w500);
  }

  static TextStyle getTextStyle18() {
    return TextStyle(fontSize: 18, fontWeight: FontWeight.w600);
  }

  static TextStyle getTextStyle20() {
    return TextStyle(fontSize: 20, fontWeight: FontWeight.normal);
  }

  static TextStyle getTextStyle30() {
    return TextStyle(
      fontSize: 30,
      fontWeight: FontWeight.normal,
      fontFamily: AppConstants.kGtSectraFineFont,
    );
  }
}

// --------------------------------
TextStyle getRegularStyle({
  double fontSize = FontSize.s12,
  required Color color,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.regular,
    color: color,
  );
}

TextStyle getBoldStyle({double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.bold,
    color: color,
  );
}

TextStyle getMediumStyle({
  double fontSize = FontSize.s12,
  required Color color,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.medium,
    color: color,
  );
}

TextStyle getSemiBoldStyle({
  double fontSize = FontSize.s12,
  required Color color,
}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.semiBold,
    color: color,
  );
}

TextStyle getLightFont({double fontSize = FontSize.s12, required Color color}) {
  return _getTextStyle(
    fontSize: fontSize,
    fontWeight: FontWeightManager.light,
    color: color,
  );
}
