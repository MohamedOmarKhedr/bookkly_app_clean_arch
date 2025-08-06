import 'package:bookly_app/core/utils/strings_managers.dart';
import 'package:bookly_app/core/utils/styles_managers.dart';
import 'package:bookly_app/features/search/presentation/managers/cubit/search_cubit.dart';
import 'package:bookly_app/features/search/presentation/views/widgets/custom_search_text_feild.dart';
import 'package:bookly_app/features/search/presentation/views/widgets/search_result_list_view_bloc_consumer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchViewBody extends StatelessWidget {
   
  const SearchViewBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 10.0),
                child: CustomSearchTextFeild(),
              ),
              Text(
                StringsManager.searchResult,
                style: StylesManager.getTextStyle18(),
              ),
              SizedBox(height: 20),
              Expanded(child: SearchResultListViewBlocConsumer()),
            ],
          ),
        );
      },
    );
  }
}
