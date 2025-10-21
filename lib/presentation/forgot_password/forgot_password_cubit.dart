import 'package:injectable/injectable.dart';
import 'package:advance/core/bloc_common/bloc/base_cubit.dart';
import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:advance/core/bloc_common/entities/error_entity.dart';

part 'forgot_password_state.dart';
part 'forgot_password_cubit.freezed.dart';

@Injectable()
class ForgotPasswordCubit extends BaseCubit<ForgotPasswordState> {
  ForgotPasswordCubit() : super(const ForgotPasswordState());
}
