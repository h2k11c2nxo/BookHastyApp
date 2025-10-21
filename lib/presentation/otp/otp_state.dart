part of 'otp_cubit.dart';

@freezed
sealed class OtpState  with _$OtpState implements BaseState {
  const OtpState._();
  const factory OtpState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
  }) = _OtpState;
}
