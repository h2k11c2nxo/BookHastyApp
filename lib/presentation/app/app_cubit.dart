import 'package:advance/core/bloc_common/bloc/base_cubit.dart';
import 'package:advance/core/enums/auth_status.dart';
import 'package:advance/core/local_storage/share_preferences.dart';
import 'package:advance/presentation/app/app_state.dart';
import 'package:injectable/injectable.dart';

@Injectable()
class AppCubit extends BaseCubit<AppState> {
  AppCubit(this._appPreferences) : super(AppState());
  final AppPreferences _appPreferences;

  Future<void> openApp() async {
    final isLoggedIn = _appPreferences.get(StorageKeys.accessToken) != null;
    Future.delayed(const Duration(milliseconds: 3500), () async {
      if (isLoggedIn) {
        emit(state.copyWith(authStatus: AuthStatus.authenticated));
        return;
      }
      emit(state.copyWith(authStatus: AuthStatus.unauthenticated));
    });
  }
}
