import 'package:bookly_app/core/utils/routes_manager.dart';
import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/core/widgets/custom_loading_indicator.dart';
import 'package:bookly_app/features/home/presentation/manader/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/widgets/custom_book_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimilarBooksListView extends StatelessWidget {
  const SimilarBooksListView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SimilarBooksCubit, SimilarBooksState>(
      builder: (context, state) {
        if (state is SimilarBooksSuccessState) {
  return SizedBox(
    height: 150,
    child: ListView.builder(
      padding: const EdgeInsets.all(0),
      scrollDirection: Axis.horizontal,
      itemCount: state.books.length,
      itemBuilder: (context, index) {
        return GestureDetector(
          onTap: () {
          Navigator.pushReplacementNamed(context, Routes.detailsBookView,
          arguments: state.books[index]);
          },
          child: CustomBookImage(imageUrl: state.books[index].image??''));
      },
    ),
  );
} else if (state is SimilarBooksFailureState){
  return CustomErrorWidget(errMessage: state.errMessage,);
} else{
  return CustomLoadingIndicator();
}
      },
    );
  }
}
