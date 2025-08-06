import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SimpleBlocObserver extends BlocObserver {
  

  @override
  void onChange(BlocBase bloc, Change change) {
    log(change.toString());
    if (kDebugMode) {
      print(change.toString());
    }
    super.onChange(bloc, change);
    
  }

  
}