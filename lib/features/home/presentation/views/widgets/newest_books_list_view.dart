import 'package:bookly_app/core/utils/routes_manager.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/book_list_view_item.dart';
import 'package:flutter/material.dart';

class NewestBooksListView extends StatefulWidget {
  final List<BookEntity> books;
  const NewestBooksListView({super.key, required this.books});

  @override
  State<NewestBooksListView> createState() => _NewestBooksListViewState();
}

class _NewestBooksListViewState extends State<NewestBooksListView> {
  
  

  

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: widget.books.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
            Navigator.pushNamed(
              context,
              Routes.detailsBookView,
              arguments: widget.books[index],
            );
          },
          child: BookListViewItem(book: widget.books[index]),
        );
      },
    );
  }
}

