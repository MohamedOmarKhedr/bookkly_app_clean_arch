import 'package:bookly_app/core/errors/failures.dart';
import 'package:bookly_app/core/use_cases/use_case.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/search/domain/repos/search_repo.dart';
import 'package:dartz/dartz.dart';

class SearchUseCase extends UseCase <List<BookEntity>,SearchRequiredModel>{
  final SearchRepo searchRepo;

  SearchUseCase(this.searchRepo);
  @override
  Future<Either<Failure, List<BookEntity>>> call([SearchRequiredModel param = const SearchRequiredModel(searchText: '', pageNumber: 0)]) {
    return searchRepo.fetchSearchBooks(searchText: param.searchText,pageNumber: param.pageNumber);
  }

}

class SearchRequiredModel{
  final String searchText;
  final int pageNumber;

  const SearchRequiredModel({required this.searchText, required this.pageNumber});

}