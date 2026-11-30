part of 'splash_bloc.dart';

enum SplashStatus { loading, done }

@immutable
class SplashState extends Equatable {
  final SplashStatus status;
  final String? nextRoute;

  const SplashState({this.status = SplashStatus.loading, this.nextRoute});

  @override
  List<Object?> get props => [status, nextRoute];
}
