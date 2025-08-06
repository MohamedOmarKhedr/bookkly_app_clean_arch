import 'package:bookly_app/core/utils/styles_managers.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/book_action.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/book_rating.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';

class BookDetailsSection extends StatelessWidget {
  final BookEntity book;
  const BookDetailsSection({super.key,required this.book});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width * .45,
          child: CustomBookImage(imageUrl: book.image??'',
          ),
        ),
        SizedBox(height: 40),
        Text(book.title, style: StylesManager.getTextStyle30(),textAlign: TextAlign.center,),
        SizedBox(height: 8),
        Text(
          book.authorName??'',
          style: StylesManager.getTextStyle18().copyWith(
            fontWeight: FontWeight.normal,
          ),
        ),
        SizedBox(height: 10),
        BookRating(),
        SizedBox(height: 15),
        BookAction(previewLink: book.previewLink??''),
        SizedBox(height: 30),
      ],
    );
  }
}
