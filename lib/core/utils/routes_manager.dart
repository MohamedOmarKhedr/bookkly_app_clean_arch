import 'package:bookly_app/core/utils/service_locator.dart';
import 'package:bookly_app/core/utils/strings_managers.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/domain/use_cases/fetch_similar_books_use_case.dart';
import 'package:bookly_app/features/home/presentation/manader/similar_books_cubit/similar_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/views/book_details_view.dart';
import 'package:bookly_app/features/home/presentation/views/home_view.dart';
import 'package:bookly_app/features/search/domain/use_case/search_use_case.dart';
import 'package:bookly_app/features/search/presentation/managers/cubit/search_cubit.dart';
import 'package:bookly_app/features/search/presentation/views/search_view.dart';
import 'package:bookly_app/features/splash/presentation/views/splash_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Routes {
  static const String splashView = '/';
  static const String homeView = '/home_view';
  static const String detailsBookView = '/details_book_view';
  static const String searchView = '/search_view';
}

class RouteGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.splashView:
        return MaterialPageRoute(builder: (_) => const SplashView());
      case Routes.homeView:
        return MaterialPageRoute(builder: (_) => const HomeView());
      case Routes.detailsBookView:
        final book = settings.arguments as BookEntity;
        return MaterialPageRoute(builder: (_) => BlocProvider(
          create: (context) => SimilarBooksCubit(getit.get<FetchSimilarBooksUseCase>()),
          child: BookDetailsView(book: book,) ,));
      case Routes.searchView:
        return MaterialPageRoute(builder: (_) => BlocProvider(create:(context) => SearchCubit(getit.get<SearchUseCase>()) ,child: const SearchView(),));
      default:
        return undefinedRoute();
    }
  }
}

Route<dynamic> undefinedRoute() {
  return MaterialPageRoute(
    builder: (_) => Scaffold(
      appBar: AppBar(title: Text(StringsManager.noRouteFound)),
      body: Center(child: Text(StringsManager.noRouteFound)),
    ),
  );
}
