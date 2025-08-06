import 'package:bookly_app/core/utils/color_manager.dart';
import 'package:bookly_app/core/utils/functions/launch_url.dart';
import 'package:bookly_app/core/widgets/custom_button.dart';
import 'package:flutter/material.dart';

class BookAction extends StatefulWidget {
  final String previewLink;
  const BookAction({super.key, required this.previewLink});

  @override
  State<BookAction> createState() => _BookActionState();
}

class _BookActionState extends State<BookAction> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: CustomButton(
              text: 'Free',
              onPressed: () {},
              fontSize: 20,
              fontWeight: FontWeight.bold,
              textColor: ColorManager.kPrimaryColor,
              backgroundColor: ColorManager.white,
              buttonBorder: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(12),
                  bottomLeft: Radius.circular(12),
                ),
              ),
            ),
          ),
          widget.previewLink != ''
              ? Expanded(
                  child: CustomButton(
                    text: 'Preview',
                    onPressed: () {
                      launchURL(widget.previewLink);
                    },
                    textColor: ColorManager.white,
                    backgroundColor: ColorManager.orange,
                    buttonBorder: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                  ),
                )
              : Expanded(
                  child: CustomButton(
                    text: 'Not Available',
                    onPressed: () {},
                    textColor: ColorManager.white,
                    backgroundColor: ColorManager.orange,
                    buttonBorder: RoundedRectangleBorder(
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(12),
                        bottomRight: Radius.circular(12),
                      ),
                    ),
                  ),
                ),
        ],
      ),
    );
  }
}
