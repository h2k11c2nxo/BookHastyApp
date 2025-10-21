part of 'verify_otp_cubit.dart';

@freezed
sealed class VerifyOtpState  with _$VerifyOtpState implements BaseState {
  const VerifyOtpState._();
  const factory VerifyOtpState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
  }) = _VerifyOtpState;
}
