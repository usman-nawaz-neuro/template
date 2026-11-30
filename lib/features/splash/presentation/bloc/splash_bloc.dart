import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:template/core/routes/routes_name.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(const SplashState()) {
    on<SplashStarted>(_onStarted);
  }

  static const _minimumDisplay = Duration(milliseconds: 1200);

  Future<void> _onStarted(
    SplashStarted event,
    Emitter<SplashState> emit,
  ) async {
    emit(const SplashState());
    await Future<void>.delayed(_minimumDisplay);
    emit(
      const SplashState(status: SplashStatus.done, nextRoute: RoutesName.home),
    );
  }
}
