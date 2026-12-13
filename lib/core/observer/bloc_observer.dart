import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movify/core/utils/app_logger.dart';

class SimpleBlocObserver extends BlocObserver {
  // @override
  // void onChange(BlocBase bloc, Change change) {
  //   super.onChange(bloc, change);
  //   log(change.toString());
  // }

  @override
  void onClose(BlocBase<void> bloc) {
    super.onClose(bloc);
    if (kDebugMode) {
      AppLogger.log('closed  $bloc');
    }
  }

  @override
  void onCreate(BlocBase<void> bloc) {
    super.onCreate(bloc);
    if (kDebugMode) {
      AppLogger.log('created  $bloc');
    }
  }

  @override
  void onError(BlocBase<dynamic> bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    AppLogger.error('Bloc error in ${bloc.runtimeType}', error, stackTrace);
  }

  // @override
  // void onTransition(
  //   Bloc<dynamic, dynamic> bloc,
  //   Transition<dynamic, dynamic> transition,
  // ) {
  //   super.onTransition(bloc, transition);
  //   log('transition  $transition');
  // }
}
