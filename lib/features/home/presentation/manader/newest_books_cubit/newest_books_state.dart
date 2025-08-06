part of 'newest_books_cubit.dart';

sealed class NewestBooksState extends Equatable {
  const NewestBooksState();

  @override
  List<Object> get props => [];
}

final class NewestBooksInitial extends NewestBooksState {}

final class NewestBooksLoagingState extends NewestBooksState {}

final class NewestBooksLoagingPaginationState extends NewestBooksState {}

final class NewestBooksSuccessState extends NewestBooksState {
  final List<BookEntity> books;

  const NewestBooksSuccessState(this.books);
  
}

final class NewestBooksFailureState extends NewestBooksState {
  final String errMessage;

  const NewestBooksFailureState(this.errMessage);

}

final class NewestBooksFailurePaginationState extends NewestBooksState {
  final String errMessage;

  const NewestBooksFailurePaginationState(this.errMessage);

}
