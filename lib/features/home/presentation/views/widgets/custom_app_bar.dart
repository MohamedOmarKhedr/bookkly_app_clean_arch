import 'package:bookly_app/core/utils/assets_manager.dart';
import 'package:bookly_app/core/utils/routes_manager.dart';
import 'package:bookly_app/core/utils/values_manager.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 35),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(ImagesManager.logo, height: AppSize.s20),
          IconButton(
            onPressed: () {
              Navigator.pushNamed(context, Routes.searchView);
            },
            icon: Icon(FontAwesomeIcons.magnifyingGlass, size: 20),
          ),
        ],
      ),
    );
  }
}
