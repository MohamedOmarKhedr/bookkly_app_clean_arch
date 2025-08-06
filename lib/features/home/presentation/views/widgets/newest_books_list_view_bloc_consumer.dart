import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/newest_books_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bookly_app/features/home/presentation/manader/newest_books_cubit/newest_books_cubit.dart';
import 'package:bookly_app/core/widgets/custom_loading_indicator.dart';
import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/core/utils/functions/show_error_snack_bar.dart';


class NewestBooksListViewBlocConsumer extends StatefulWidget {
  const NewestBooksListViewBlocConsumer({super.key});

  @override
  State<NewestBooksListViewBlocConsumer> createState() =>
      _NewestBooksListViewBlocConsumerState();
}

class _NewestBooksListViewBlocConsumerState
    extends State<NewestBooksListViewBlocConsumer> {
      List<BookEntity> books = [];
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<NewestBooksCubit, NewestBooksState>(
      listener: (context, state) {
        if(state is NewestBooksFailurePaginationState){
          showErrorSnackBar(context: context, message :state.errMessage);
        } else if (state is NewestBooksSuccessState){
          books.addAll(state.books);
        }
      },
      builder: (context, state) {
        if (state is NewestBooksSuccessState||state is NewestBooksLoagingPaginationState || state is NewestBooksFailurePaginationState) {
          return NewestBooksListView(books: books);
        } else if (state is NewestBooksFailureState) {
          return CustomErrorWidget(errMessage: state.errMessage);
        } else {
          return CustomLoadingIndicator();
        }
      },
    );
  }
}
