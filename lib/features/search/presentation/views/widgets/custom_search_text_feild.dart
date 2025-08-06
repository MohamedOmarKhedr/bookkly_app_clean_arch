import 'package:bookly_app/core/utils/color_manager.dart';
import 'package:bookly_app/core/utils/strings_managers.dart';
import 'package:bookly_app/core/widgets/debouncer.dart';
import 'package:bookly_app/features/search/presentation/managers/cubit/search_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class CustomSearchTextFeild extends StatefulWidget {
  const CustomSearchTextFeild({super.key});

  @override
  State<CustomSearchTextFeild> createState() => _CustomSearchTextFeildState();
}

class _CustomSearchTextFeildState extends State<CustomSearchTextFeild> {
  late SearchCubit searchCubit;
  Debouncer debouncer = Debouncer();
  @override
  void initState() {
    searchCubit = BlocProvider.of<SearchCubit>(context);
    super.initState();
  }
  
  @override
  Widget build(BuildContext context) {
    return TextField(
      onChanged: (value) {
        debouncer.call((){
        searchCubit.fetchSearchBooks(searchText: value, pageNumber: 0);
        });
        
      },
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: ColorManager.white, width: 2),
        ),
        hintText: StringsManager.search,
        hintStyle: const TextStyle(
          color: ColorManager.white,
          fontWeight: FontWeight.bold,
        ),
        labelText: StringsManager.search,
        labelStyle: const TextStyle(
          color: ColorManager.white,
          fontWeight: FontWeight.bold,
        ),
        suffixIcon: IconButton(
          onPressed: () {},
          icon: Opacity(
            opacity: .7,
            child: Icon(FontAwesomeIcons.magnifyingGlass, size: 20),
          ),
        ),
      ),
    );
  }
}
