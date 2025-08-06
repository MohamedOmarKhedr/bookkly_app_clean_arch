import 'package:bookly_app/core/utils/strings_managers.dart';
import 'package:bookly_app/core/utils/styles_managers.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/similar_books_list_view.dart';
import 'package:flutter/material.dart';

class SimilarBooksSection extends StatelessWidget {
  const SimilarBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              StringsManager.youCanAlsoLike,
              style: StylesManager.getTextStyle14().copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        SizedBox(height: 15),
        SimilarBooksListView(),
      ],
    );
  }
}
