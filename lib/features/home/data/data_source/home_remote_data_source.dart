import 'package:bookly_app/core/utils/api_service.dart';
import 'package:bookly_app/core/utils/constants_manger.dart';
import 'package:bookly_app/core/utils/functions/saveBooksData.dart';
import 'package:bookly_app/features/home/data/models/book_model/book_model.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';

abstract class HomeRemoteDataSource {
  Future<List<BookEntity>> fetchFeaturedBook({int pageNumber = 0});
  Future<List<BookEntity>> fetchNewestBook({int pageNumber = 0});
  Future<List<BookEntity>> fetchSimilarBook({required String category});
}

class HomeRemoteDataSourceImpl extends HomeRemoteDataSource{
  final ApiService apiService;

  HomeRemoteDataSourceImpl({required this.apiService});
  
  @override
  Future<List<BookEntity>> fetchFeaturedBook({int pageNumber = 0}) async {
    var response= await  apiService.get(
        endPoint: 
         'volumes?Filtering=free-ebooks&q=subject:programming&startIndex=${pageNumber*10}',);
         final bookModel = BookModel.fromJson(response);
         List<BookEntity> books = bookModel.items
            ?.map((item) => item as BookEntity) // هنا يتم تحويل BookItem إلى BookEntity
            .toList() ?? [];
         saveBooksData(books:books,boxName:AppConstants.kFeaturedBooks);
         return books; 
  }

  

  @override
  Future<List<BookEntity>> fetchNewestBook({int pageNumber = 0}) async{
    var response= await  apiService.get(
        endPoint:
         'volumes?Filtering=free-ebooks&Sorting=newest&q=Computer Science&startIndex=${pageNumber*10}',);
         final bookModel = BookModel.fromJson(response);
         List<BookEntity> books = bookModel.items!;
         saveBooksData(books: books, boxName: AppConstants.kNewestBooks);
         return books; 
  }
  
  @override
  Future<List<BookEntity>> fetchSimilarBook({required String category}) async{
    var response = await apiService.get(endPoint: 'volumes?Filtering=free-ebooks&Sorting=newest&q=$category');
    final BookModel bookModel = BookModel.fromJson(response);
    List<BookEntity> books = bookModel.items??[];
    return books;
  }


}