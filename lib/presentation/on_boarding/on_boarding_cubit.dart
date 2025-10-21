import 'package:advance/core/local_storage/share_preferences.dart';
import 'package:injectable/injectable.dart';
import 'package:advance/core/bloc_common/bloc/base_cubit.dart';
import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:advance/core/bloc_common/entities/error_entity.dart';

part 'on_boarding_state.dart';
part 'on_boarding_cubit.freezed.dart';

@Injectable()
class OnBoardingCubit extends BaseCubit<OnBoardingState> {
  OnBoardingCubit(this._preferences) : super(const OnBoardingState());

  final AppPreferences _preferences;

  void onPageChanged({required int index}) {
    emit(state.copyWith(currentPage: index));
  }

  void setOnBoarding() {
    _preferences.set(StorageKeys.onBoarding, true);
  }

  int get currentPage => state.currentPage;
}
