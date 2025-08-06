import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/domain/use_cases/fetch_newest_books_use_case.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'newest_books_state.dart';

class NewestBooksCubit extends Cubit<NewestBooksState> {
  NewestBooksCubit(this.fetchNewestBooksUseCase) : super(NewestBooksInitial());

  final FetchNewestBooksUseCase fetchNewestBooksUseCase;

  Future<void> fetchNewestBooks({pageNumber =0})async {
    if(pageNumber==0) {
      emit(NewestBooksLoagingState());
    } else {
      emit(NewestBooksLoagingPaginationState());
    }
    var result = await fetchNewestBooksUseCase.call(pageNumber);
    result.fold((failure){if (pageNumber==0) {
      emit(NewestBooksFailureState(failure.errMessage));
    } else {
      emit(NewestBooksFailurePaginationState(failure.errMessage));
    }
    },(books){
      emit(NewestBooksSuccessState(books));
    });
  }
  
} 
