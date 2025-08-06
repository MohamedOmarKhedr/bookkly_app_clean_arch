import 'package:bookly_app/core/utils/constants_manger.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:hive_flutter/adapters.dart';

abstract class HomeLocalDataSource {
  List<BookEntity> fetchFeaturedBook({int pageNumber = 0});
  List<BookEntity> fetchNewestBook({int pageNumber = 0});
}

class HomeLocalDataSourceImpl extends HomeLocalDataSource{
  @override
  List<BookEntity> fetchFeaturedBook({int pageNumber = 0}) {
    var box = Hive.box<BookEntity>(AppConstants.kFeaturedBooks);
    int startIndex = pageNumber *10;
    int endIndex = (pageNumber + 1) *10;
    int boxLength = box.length;
    if(endIndex > boxLength){
      return [];
    }
    return box.values.toList().sublist(startIndex,endIndex);
  }

  @override
  List<BookEntity> fetchNewestBook({int pageNumber = 0}) {
    var box = Hive.box<BookEntity>(AppConstants.kNewestBooks);
    int startIndex = pageNumber*10;
    int endIndex = (pageNumber+1)*10;
    int boxLength = box.length;
    if(endIndex>boxLength){
      return [];
    }
    return box.values.toList().sublist(startIndex,endIndex);
  }

}