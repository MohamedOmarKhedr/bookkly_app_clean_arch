import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/search/domain/use_case/search_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchUseCase searchUseCase;

  SearchCubit(this.searchUseCase) : super(SearchInitial());

  int nextPageNumber = 0;
  String searchText = '';
  List<BookEntity> books = [];

  Future<void> fetchSearchBooks({
    required String searchText,
    required int pageNumber,
  }) async {
    if (nextPageNumber == 0) {
      emit(SearchLoadingState());
    } else {
      emit(SearchLoadingPaginationState());
    }

    if (this.searchText != searchText) {
      this.searchText = searchText;
      nextPageNumber = 0;
      books = [];
    }

    SearchRequiredModel searchRequiredModel = SearchRequiredModel(
      searchText: searchText,
      pageNumber: pageNumber,
    );

    var result = await searchUseCase.call(searchRequiredModel);
    result.fold(
      (failure) {
        if (nextPageNumber == 0) {
          emit(SearchFailureState(errMessage: failure.errMessage));
        } else {
          emit(SearchFailurePaginationState(errMessage: failure.errMessage));
        }
      },
      (books) {
        emit(SearchSuccessState(books: books));
      },
    );
  }
}
