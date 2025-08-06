import 'package:bookly_app/core/utils/functions/show_error_snack_bar.dart';
import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/core/widgets/custom_loading_indicator.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/presentation/manader/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/featured_book_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FeaturedBooksListViewBlocConsumer extends StatefulWidget {
  const FeaturedBooksListViewBlocConsumer({super.key});

  @override
  State<FeaturedBooksListViewBlocConsumer> createState() => _FeaturedBooksListViewBlocConsumerState();
}

class _FeaturedBooksListViewBlocConsumerState extends State<FeaturedBooksListViewBlocConsumer> {
  List<BookEntity> books = [];

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FeaturedBooksCubit, FeaturedBooksState>(
        listener: (context, state) {
          if(state is FeaturedBooksSuccessState){
            books.addAll(state.books);
          } else if (state is FeaturedBooksPaginationFailureState){
            showErrorSnackBar(context: context, message: state.errMessage);
          }
        },

        builder: (context, state) {
          if (state is FeaturedBooksSuccessState|| state is FeaturedBooksPaginationLoadingState || state is FeaturedBooksPaginationFailureState) {
            return FeaturedBookListView(books: books);
          }
          else if (state is FeaturedBooksFailureState){
            return CustomErrorWidget(errMessage:state.errMessage ,);
            }
          else {
            return CustomLoadingIndicator();
          }
            },
          );
  }
}