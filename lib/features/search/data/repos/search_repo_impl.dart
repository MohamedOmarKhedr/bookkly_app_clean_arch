import 'package:bookly_app/core/errors/failures.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/search/data/data_source/search_remote_data_source.dart';
import 'package:bookly_app/features/search/domain/repos/search_repo.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

class SearchRepoImpl extends SearchRepo{
  final SearchRemoteDataSource searchRemoteDataSource;
  SearchRepoImpl(this.searchRemoteDataSource);
  @override
  Future<Either<Failure, List<BookEntity>>> fetchSearchBooks({required String searchText,required int pageNumber}) async {
    try {
  List<BookEntity> books = await searchRemoteDataSource.fetchSearchBooks(searchText: searchText,pageNumber:pageNumber);
  return right(books) ;
} on Exception catch (e) {
  if (e is DioException){
    return left(ServerFailure.fromDioError(e));
  }
  return left(ServerFailure(e.toString()));
}


  }
}