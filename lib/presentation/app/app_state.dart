import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:advance/core/bloc_common/entities/error_entity.dart';
import 'package:advance/core/enums/auth_status.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_state.freezed.dart';

@freezed
abstract class AppState with _$AppState implements BaseState {
  AppState._();
  factory AppState({
    @Default(PageStatus.loaded) PageStatus pageStatus,
    @Default(false) bool processing,
    @Default(null) ErrorEntity? errorEntity,
    @Default(AuthStatus.unknown) authStatus,
  }) = _AppState;
}
