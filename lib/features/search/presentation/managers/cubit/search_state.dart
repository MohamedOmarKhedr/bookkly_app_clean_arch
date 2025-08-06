part of 'search_cubit.dart';

sealed class SearchState extends Equatable {
  const SearchState();

  @override
  List<Object> get props => [];
}

final class SearchInitial extends SearchState {}

final class SearchLoadingState extends SearchState {}

final class SearchFailureState extends SearchState {
  final String errMessage;

  const SearchFailureState({required this.errMessage});
}

final class SearchLoadingPaginationState extends SearchState {}

final class SearchFailurePaginationState extends SearchState {
  final String errMessage;

  const SearchFailurePaginationState({required this.errMessage});
}

final class SearchSuccessState extends SearchState {
  final List<BookEntity> books;

  const SearchSuccessState({required this.books});
}

