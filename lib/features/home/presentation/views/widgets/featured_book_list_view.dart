import 'package:bookly_app/core/utils/routes_manager.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/presentation/manader/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeaturedBookListView extends StatefulWidget {
  final List<BookEntity> books;
  const FeaturedBookListView({super.key, required this.books});

  @override
  State<FeaturedBookListView> createState() => _FeaturedBookListViewState();
}

class _FeaturedBookListViewState extends State<FeaturedBookListView> {
  final ScrollController _scrollController = ScrollController();
  late int nextPageNumber;
  late bool isLoading;

  @override
  void initState() {
    nextPageNumber = 1;
    isLoading =false;
    super.initState();
    _scrollController.addListener(_scrollListener);
  }
  void _scrollListener() async{
    var currentPosition= _scrollController.position.pixels;
    var maxScrollPosition= _scrollController.position.maxScrollExtent;
    
    if(currentPosition >= .7* maxScrollPosition){
      if (!isLoading) {
        isLoading = true;
        await BlocProvider.of<FeaturedBooksCubit>(context).fetchFeaturedBooks(pageNumber: nextPageNumber++);
        isLoading = false;
}
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
          height: MediaQuery.of(context).size.height * 0.3,
          child: ListView.builder(
              padding: EdgeInsets.all(0),
              controller: _scrollController,
              scrollDirection: Axis.horizontal,
              itemCount: widget.books.length,
              itemBuilder: (context, index) {
                return GestureDetector(
          onTap: () {
                Navigator.pushNamed(context, Routes.detailsBookView,
                arguments: widget.books[index]);
              },
          child: CustomBookImage(
            imageUrl: widget.books[index].image?? '' ),
                );
              },
              ),
        );
    
  }
}

