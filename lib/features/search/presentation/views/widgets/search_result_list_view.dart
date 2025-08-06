import 'package:bookly_app/core/utils/routes_manager.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/book_list_view_item.dart';
import 'package:bookly_app/features/search/presentation/managers/cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchResultListView extends StatefulWidget {
  final List<BookEntity> books;

  const SearchResultListView({super.key, required this.books});

  @override
  State<SearchResultListView> createState() => _SearchResultListViewState();
}

class _SearchResultListViewState extends State<SearchResultListView> {
  final ScrollController scrollController = ScrollController();
  late SearchCubit searchCubit;
  bool isLoading = false;

  @override
  void initState() {
    searchCubit = BlocProvider.of<SearchCubit>(context);
    super.initState();
    scrollController.addListener(scrollListener);
  }

  @override
  void dispose() {
    scrollController.removeListener(scrollListener);
    scrollController.dispose();
    super.dispose();
  }

  void scrollListener() async {
    double currentPosition = scrollController.position.pixels;
    double maxPosition = scrollController.position.maxScrollExtent;
    if (currentPosition >= .7 * maxPosition) {
      if (!isLoading) {
        isLoading = true;
        
          await BlocProvider.of<SearchCubit>(context).fetchSearchBooks(
          searchText: searchCubit.searchText,
          pageNumber: ++searchCubit.nextPageNumber,);
        
        
        isLoading = false;
      }
      
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      controller: scrollController,
      padding: EdgeInsets.zero,
      itemCount: searchCubit.books.length,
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
