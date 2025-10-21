part of 'forgot_password_cubit.dart';

@freezed
sealed class ForgotPasswordState  with _$ForgotPasswordState implements BaseState {
  const ForgotPasswordState._();
  const factory ForgotPasswordState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
  }) = _ForgotPasswordState;
}
