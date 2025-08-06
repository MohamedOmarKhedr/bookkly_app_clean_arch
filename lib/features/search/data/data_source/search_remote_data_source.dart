import 'package:bookly_app/core/utils/api_service.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';

abstract class SearchRemoteDataSource {
  Future<List<BookEntity>> fetchSearchBooks({required String searchText,required int pageNumber});
}

class SearchRemoteDataSourceImpl extends SearchRemoteDataSource {
  final ApiService apiService;

  SearchRemoteDataSourceImpl(this.apiService);
  @override
  Future<List<BookEntity>> fetchSearchBooks({required String searchText,required int pageNumber}) async {
    

    String endPoint = 'volumes?q=subject:$searchText&startIndex=${pageNumber*10}';
    var response = await apiService.get(endPoint: endPoint);
    final BookModel bookModel = BookModel.fromJson(response);
    List<BookEntity> books = bookModel.items??[];
    return books;
  }

  }
  