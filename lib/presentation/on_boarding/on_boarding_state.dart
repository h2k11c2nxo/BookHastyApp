part of 'on_boarding_cubit.dart';

@freezed
sealed class OnBoardingState with _$OnBoardingState implements BaseState {
  const OnBoardingState._();
  const factory OnBoardingState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default(0) int currentPage,
  }) = _OnBoardingState;
}
