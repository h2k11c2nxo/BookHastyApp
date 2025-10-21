import 'package:advance/core/enums/auth_type.dart';
import 'package:advance/core/extensions/validator_extension.dart';
import 'package:advance/generated/assets.gen.dart';
import 'package:injectable/injectable.dart';
import 'package:advance/core/bloc_common/bloc/base_cubit.dart';
import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:advance/core/bloc_common/entities/error_entity.dart';

part 'login_state.dart';
part 'login_cubit.freezed.dart';

@Injectable()
class LoginCubit extends BaseCubit<LoginState> {
  LoginCubit() : super(const LoginState());

  void setAuthType(AuthType type) {
    emit(state.copyWith(authType: type));
  }

  void updateType(AuthType type) {
    if (type == AuthType.register) {
      emit(state.copyWith(authType: AuthType.login));
    } else {
      emit(state.copyWith(authType: AuthType.register));
    }
  }

  void onChangedPassword(String value) {
    emit(state.copyWith(password: value));
  }

  void onChangedPhone(String value) {
    emit(state.copyWith(phone: value));
  }

  void onNameChanged(String value) {
    emit(state.copyWith(name: value));
  }

  Future<bool> onTapLogin() async {
    return launch(() async {
      final isValid = state.isValid;
      return isValid;
    });
  }
}
