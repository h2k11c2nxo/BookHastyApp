import 'package:injectable/injectable.dart';
import 'package:advance/core/bloc_common/bloc/base_cubit.dart';
import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:advance/core/bloc_common/entities/error_entity.dart';

part 'splash_state.dart';
part 'splash_cubit.freezed.dart';

@Injectable()
class SplashCubit extends BaseCubit<SplashState> {
  SplashCubit() : super(const SplashState());
}
