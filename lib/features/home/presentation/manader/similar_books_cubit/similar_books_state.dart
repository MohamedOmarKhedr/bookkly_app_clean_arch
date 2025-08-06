part of 'similar_books_cubit.dart';

abstract class SimilarBooksState  {}

final class SimilarBooksInitial extends SimilarBooksState {}

final class SimilarBooksLoadingState extends SimilarBooksState {}

final class SimilarBooksSuccessState extends SimilarBooksState {
  final List<BookEntity> books;

  SimilarBooksSuccessState(this.books);

}
final class SimilarBooksFailureState extends SimilarBooksState {
  final String errMessage;

  SimilarBooksFailureState(this.errMessage);

}

