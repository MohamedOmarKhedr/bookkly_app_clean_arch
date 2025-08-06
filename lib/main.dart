import 'package:bookly_app/core/utils/constants_manger.dart';
import 'package:bookly_app/core/utils/routes_manager.dart';
import 'package:bookly_app/core/utils/service_locator.dart';
import 'package:bookly_app/core/utils/simple_bloc_observer.dart';
import 'package:bookly_app/core/utils/theme_manager.dart';
import 'package:bookly_app/features/home/domain/entities/book_entity.dart';
import 'package:bookly_app/features/home/domain/use_cases/fetch_featured_books_use_case.dart';
import 'package:bookly_app/features/home/domain/use_cases/fetch_newest_books_use_case.dart';
import 'package:bookly_app/features/home/presentation/manader/featured_books_cubit/featured_books_cubit.dart';
import 'package:bookly_app/features/home/presentation/manader/newest_books_cubit/newest_books_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/adapters.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  

  Hive.registerAdapter(BookEntityAdapter());
  await Hive.initFlutter();
  await Hive.openBox<BookEntity>(AppConstants.kFeaturedBooks);
  await Hive.openBox<BookEntity>(AppConstants.kNewestBooks);

  setupServiceLocator();

  Bloc.observer = SimpleBlocObserver();
  
  runApp(const BooklyApp());

}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => NewestBooksCubit(
            getit.get<FetchNewestBooksUseCase>()
          )..fetchNewestBooks(),
        ),
        BlocProvider(
          create: (context) => FeaturedBooksCubit(
            getit.get<FetchFeaturedBooksUseCase>()
          )..fetchFeaturedBooks(),
        ),
      ],
      child:  MaterialApp(
        debugShowCheckedModeBanner: false, 
        title: 'Bookly App', 
        theme: getApplicationTheme(),
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}
