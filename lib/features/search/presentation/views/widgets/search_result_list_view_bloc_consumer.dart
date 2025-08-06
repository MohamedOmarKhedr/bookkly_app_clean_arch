import 'package:bookly_app/core/utils/functions/show_error_snack_bar.dart';
import 'package:bookly_app/core/widgets/custom_error_widget.dart';
import 'package:bookly_app/core/widgets/custom_loading_indicator.dart';
import 'package:bookly_app/features/search/presentation/managers/cubit/search_cubit.dart';
import 'package:bookly_app/features/search/presentation/views/widgets/search_result_list_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchResultListViewBlocConsumer extends StatefulWidget {
  const SearchResultListViewBlocConsumer({super.key});

  @override
  State<SearchResultListViewBlocConsumer> createState() =>
      _SearchResultListViewBlocConsumerState();
}

class _SearchResultListViewBlocConsumerState
    extends State<SearchResultListViewBlocConsumer> {


    late SearchCubit searchCubit;
    @override
  void initState() {
    searchCubit = BlocProvider.of<SearchCubit>(context);
    super.initState();
  }
    



  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchCubit, SearchState>(
      listener: (context, state) {
        if (state is SearchSuccessState) {
          searchCubit.books.addAll(state.books);
        } else if (state is SearchFailurePaginationState) {
          showErrorSnackBar(context: context, message: state.errMessage);
        }
      },
      builder: (context, state) {
        if (state is SearchSuccessState || state is SearchLoadingPaginationState || state is SearchFailurePaginationState) {
          return SearchResultListView(books: searchCubit.books,);
        } else if (state is SearchFailureState) {
          return CustomErrorWidget(errMessage: state.errMessage);
        } else if (state is SearchLoadingState) {
          return const CustomLoadingIndicator();
        }
        return Container();
      },
    );
  }
}
