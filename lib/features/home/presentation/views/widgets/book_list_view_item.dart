import 'package:bookly_app/core/utils/constants_manger.dart';
import 'package:bookly_app/core/utils/styles_managers.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/book_rating.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';

class BookListViewItem extends StatelessWidget {
  const BookListViewItem({super.key, required this.book});
  final BookEntity book;


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child:SizedBox(
        height:140,
        child: Row(            
          children: [
            CustomBookImage(imageUrl: book.image??''),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal:16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: Text(
                        book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: StylesManager.getTextStyle18().copyWith(
                          fontFamily: AppConstants.kGtSectraFineFont,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 0.5,
                      child: Text(
                        book.authorName??'',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: StylesManager.getTextStyle14().copyWith(),
                      ),
                    ),
                    Row(
                      children: [
                        Text(
                          'Free',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: StylesManager.getTextStyle20().copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Spacer(),
                        BookRating(),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
