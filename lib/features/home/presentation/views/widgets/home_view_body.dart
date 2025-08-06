import 'package:bookly_app/core/utils/strings_managers.dart';
import 'package:bookly_app/core/utils/styles_managers.dart';
import 'package:bookly_app/features/home/presentation/manader/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_app_bar.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/featured_books_list_view_bloc_consumer.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/newest_books_list_view_bloc_consumer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeViewBody extends StatefulWidget {
  const HomeViewBody({super.key});

  @override
  State<HomeViewBody> createState() => _HomeViewBodyState();
}

class _HomeViewBodyState extends State<HomeViewBody> {
  int nextPageNumber = 1;
  bool isLoading = false;
  late final ScrollController _scrollController;

  void _scrollListener() async {
    var currentListIndex = _scrollController.position.pixels;
    var maxScrollPosition = _scrollController.position.maxScrollExtent;
    print('Scroll position: ${_scrollController.position.pixels}');
    print('Max scroll: ${_scrollController.position.maxScrollExtent}');
    if (currentListIndex >= .7 * maxScrollPosition) {
      if (!isLoading) {
        isLoading = true;
        await BlocProvider.of<NewestBooksCubit>(
          context,
        ).fetchNewestBooks(pageNumber: nextPageNumber++);
        isLoading = false;
      }
    }
  }
  @override
  void initState() {
    _scrollController = ScrollController();
    super.initState();
    _scrollController.addListener(_scrollListener);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SingleChildScrollView(
        controller: _scrollController,
        physics: const BouncingScrollPhysics(),
        child: 
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomAppBar(),
              FeaturedBooksListViewBlocConsumer(),
              SizedBox(height: 40),
              Text(
                StringsManager.newestSeller,
                style: StylesManager.getTextStyle18(),
              ),
              NewestBooksListViewBlocConsumer(),
            ],
          ),
          
        
      ),
    );
  }
}
