// service locater == Dependency Injection

import 'package:bookly_app/core/utils/api_service.dart';
import 'package:bookly_app/features/home/data/data_source/home_local_data_source.dart';
import 'package:bookly_app/features/home/data/data_source/home_remote_data_source.dart';
import 'package:bookly_app/features/home/data/repos/home_repo_impl.dart';
import 'package:bookly_app/features/home/domain/use_cases/fetch_featured_books_use_case.dart';
import 'package:bookly_app/features/home/domain/use_cases/fetch_newest_books_use_case.dart';
import 'package:bookly_app/features/home/domain/use_cases/fetch_similar_books_use_case.dart';
import 'package:bookly_app/features/search/data/data_source/search_remote_data_source.dart';
import 'package:bookly_app/features/search/data/repos/search_repo_impl.dart';
import 'package:bookly_app/features/search/domain/use_case/search_use_case.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

final getit = GetIt.instance;

void setupServiceLocator() {
  getit.registerSingleton<ApiService>(ApiService(Dio()));
  getit.registerSingleton<HomeRemoteDataSourceImpl>(
    HomeRemoteDataSourceImpl(apiService: getit.get<ApiService>()),
  );

  getit.registerSingleton<HomeLocalDataSourceImpl>(HomeLocalDataSourceImpl());

  getit.registerSingleton<HomeRepoImpl>(
    HomeRepoImpl(
      homeRemoteDataSource: getit.get<HomeRemoteDataSourceImpl>(),
      homeLocalDataSource: getit
          .get<HomeLocalDataSourceImpl>(), // <--- الآن يتم جلبه من GetIt
    ),
  );

  getit.registerSingleton<FetchFeaturedBooksUseCase>(
    FetchFeaturedBooksUseCase(getit.get<HomeRepoImpl>()),
  );
  getit.registerSingleton<FetchNewestBooksUseCase>(
    FetchNewestBooksUseCase(getit.get<HomeRepoImpl>()),
  );
  getit.registerSingleton<FetchSimilarBooksUseCase>(
    FetchSimilarBooksUseCase(getit.get<HomeRepoImpl>()),
  );

  // search view
  getit.registerSingleton<SearchRepoImpl>(
    SearchRepoImpl(SearchRemoteDataSourceImpl(getit.get<ApiService>())),
  );

  getit.registerSingleton<SearchUseCase>(SearchUseCase(getit.get<SearchRepoImpl>()));
}
