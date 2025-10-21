import 'package:injectable/injectable.dart';
import 'package:advance/core/bloc_common/bloc/base_cubit.dart';
import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:advance/core/bloc_common/entities/error_entity.dart';

part 'otp_state.dart';
part 'otp_cubit.freezed.dart';

@Injectable()
class OtpCubit extends BaseCubit<OtpState> {
  OtpCubit() : super(const OtpState());
}
