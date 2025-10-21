part of 'splash_cubit.dart';

@freezed
sealed class SplashState  with _$SplashState implements BaseState {
  const SplashState._();
  const factory SplashState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
  }) = _SplashState;
}
