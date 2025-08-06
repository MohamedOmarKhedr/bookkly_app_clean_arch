import 'package:bookly_app/core/utils/color_manager.dart';
import 'package:bookly_app/core/utils/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    // colors theme
    primaryColor: ColorManager.kPrimaryColor,
    primaryColorLight: ColorManager.white,
    primaryColorDark: ColorManager.kPrimaryColor,

    splashColor: ColorManager.white,
    scaffoldBackgroundColor: ColorManager.kPrimaryColor,
    // cardView theme
    cardTheme: CardThemeData(
      color: ColorManager.white,
      shadowColor: ColorManager.kPrimaryColor,
      elevation: AppSize.s4,
    ),
    // appBar theme

    // button theme

    // elevated button theme

    // text theme
    textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),

    // input decoration theme (text form feild)
    inputDecorationTheme: InputDecorationTheme(
      // content padding
      contentPadding: EdgeInsets.all(AppPadding.p12),
      // hint style

      // enabled border
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.white, width: AppSize.s1_5),
        borderRadius: BorderRadius.circular(AppSize.s8),
      ),
      // focused border
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.white, width: AppSize.s1_5),
        borderRadius: BorderRadius.circular(AppSize.s8),
      ),
      // error border
      errorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.error, width: AppSize.s1_5),
        borderRadius: BorderRadius.circular(AppSize.s8),
      ),
      // disabled border
      disabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.white, width: AppSize.s1_5),
        borderRadius: BorderRadius.circular(AppSize.s8),
      ),
      // focused error border
      focusedErrorBorder: OutlineInputBorder(
        borderSide: BorderSide(color: ColorManager.white, width: AppSize.s1_5),
        borderRadius: BorderRadius.circular(AppSize.s8),
      ),
    ),

    //
    iconTheme: IconThemeData(color: ColorManager.white),
  );
}
