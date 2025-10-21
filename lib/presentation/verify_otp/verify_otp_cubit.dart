import 'package:injectable/injectable.dart';
import 'package:advance/core/bloc_common/bloc/base_cubit.dart';
import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:advance/core/bloc_common/entities/error_entity.dart';

part 'verify_otp_state.dart';
part 'verify_otp_cubit.freezed.dart';

@Injectable()
class VerifyOtpCubit extends BaseCubit<VerifyOtpState> {
  VerifyOtpCubit() : super(const VerifyOtpState());
}
