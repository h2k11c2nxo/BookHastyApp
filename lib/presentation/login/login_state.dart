part of 'login_cubit.dart';

@freezed
sealed class LoginState with _$LoginState implements BaseState {
  const LoginState._();

  const factory LoginState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default(AuthType.login) AuthType authType,
    String? password,
    String? phone,
    String? name,
  }) = _LoginState;

  String get iconUrlOne {
    if (password == null) return Assets.icons.icDelete;
    if (password!.isValidMinLengthPassword) {
      return Assets.icons.icCheck;
    } else {
      return Assets.icons.icDelete;
    }
  }

  String get iconUrlTwo {
    if (password == null) return Assets.icons.icDelete;
    if (password!.hasAtLeastOneNumber) {
      return Assets.icons.icCheck;
    } else {
      return Assets.icons.icDelete;
    }
  }

  String get iconUrlThree {
    if (password == null) return Assets.icons.icDelete;
    if (password!.hasAtLeastOneUppercaseCharacter) {
      return Assets.icons.icCheck;
    } else {
      return Assets.icons.icDelete;
    }
  }

  bool get isValid {
    if (authType == AuthType.login) {
      return phone?.isNotEmpty == true && password?.isNotEmpty == true;
    } else {
      return phone?.isNotEmpty == true && password?.isNotEmpty == true && name?.isNotEmpty == true;
    }
  }
}
