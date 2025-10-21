import 'package:advance/core/bloc_common/bloc/base_state.dart';
import 'package:advance/core/di/injector.dart';
import 'package:advance/core/extensions/object_extension.dart';
import 'package:advance/core/extensions/widget_extensions.dart';
import 'package:advance/core/styles/app_colors.dart';
import 'package:advance/core/utils/keyboard.dart';
import 'package:advance/presentation/widgets/loading/loading_indicator.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:advance/core/bloc_common/entities/error_entity.dart';
import 'base_cubit.dart';

abstract class BasePage<C extends BaseCubit<S>, S extends BaseState>
    extends StatefulWidget
    implements AutoRouteWrapper {
  const BasePage({super.key});

  Widget builder(BuildContext context, C cubit, S state) {
    return const SizedBox();
  }

  void onInitState(BuildContext context) {}

  void onDispose(BuildContext context) {}

  C buildCubit(BuildContext context) {
    return getIt<C>();
  }

  @override
  Widget wrappedRoute(BuildContext context) {
    return BlocProvider<C>(create: (_) => buildCubit(context), child: this);
  }

  @override
  State<BasePage> createState() => BasePageState<BasePage<C, S>, C, S>();
}

class BasePageState<
  W extends BasePage<C, S>,
  C extends BaseCubit<S>,
  S extends BaseState
>
    extends State<W> {
  late C cubit;
  bool _isDialogShowing = false;

  @override
  @mustCallSuper
  void initState() {
    super.initState();
    cubit = context.read<C>();
    widget.onInitState(context);
    cubit.initData();
  }

  void onViewLoaded(BuildContext context, C cubit, S state) {}

  @override
  @mustCallSuper
  void dispose() {
    super.dispose();
    widget.onDispose(context);
  }

  void handleError(
    BuildContext context,
    Object? error, [
    StackTrace? stackTrace,
  ]) {
    final message = error?.as<ErrorEntity>()?.message ?? 'Có lỗi xảy ra';
    final title = error?.as<ErrorEntity>()?.title ?? 'Thông báo lỗi';
    // getIt<GlobalEvent>().onMessageReceived(AppMessage.error(content: message, title: title));
  }

  Widget builder(BuildContext context, C cubit, S state) {
    return widget.builder(context, cubit, state);
  }

  void _showLoadingDialog(BuildContext context) {
    if (!_isDialogShowing && mounted) {
      _isDialogShowing = true;
      showDialog<void>(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return const AlertDialog(
            backgroundColor: Colors.transparent,
            content: LoadingIndicatorWidget(),
          );
        },
      ).then((_) {
        _isDialogShowing = false;
      });
    }
  }

  void _hideLoadingDialog() {
    if (_isDialogShowing && mounted) {
      if (Navigator.canPop(context)) {
        Navigator.pop(context);
      }
      _isDialogShowing = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => hideKeyboard(),
      child: MultiBlocListener(
        listeners: [
          BlocListener<C, S>(
            listenWhen: (preState, state) {
              return preState.pageStatus == PageStatus.loading &&
                  state.pageStatus == PageStatus.loaded;
            },
            listener: (context, state) {
              onViewLoaded(context, context.read<C>(), context.read<C>().state);
            },
          ),
          BlocListener<C, S>(
            listenWhen: (preState, state) {
              return preState.processing != state.processing;
            },
            listener: (context, state) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (state.processing) {
                  _showLoadingDialog(context);
                } else {
                  _hideLoadingDialog();
                }
              });
            },
          ),
          BlocListener<C, S>(
            listenWhen: (preState, state) {
              return preState.errorEntity != state.errorEntity &&
                  state.pageStatus == PageStatus.loaded;
            },
            listener: (context, state) {
              if (state.errorEntity != null) {
                handleError(context, state.errorEntity);
              }
            },
          ),
        ],
        child: BlocSelector<C, S, PageStatus>(
          selector: (state) => state.pageStatus,
          builder: (context, pageStatus) {
            final hasMaterialApp =
                context.findAncestorWidgetOfExactType<MaterialApp>() != null;

            return switch (pageStatus) {
              PageStatus.initial =>
                hasMaterialApp
                    ? const _InitialPage()
                    : const _SafeInitialPage(),
              PageStatus.loading =>
                hasMaterialApp
                    ? const _LoadingPage()
                    : const _SafeLoadingPage(),
              PageStatus.loaded => builder(
                context,
                context.read<C>(),
                context.read<C>().state,
              ),
              PageStatus.error => BlocSelector<C, S, ErrorEntity?>(
                selector: (state) => state.errorEntity,
                builder: (context, errorEntity) {
                  if (hasMaterialApp) {
                    return _ErrorPage(
                      message: errorEntity?.message ?? '',
                      retry: () {
                        context.read<C>().retry();
                      },
                    );
                  } else {
                    return _SafeErrorPage(
                      message: errorEntity?.message ?? '',
                      retry: () {
                        context.read<C>().retry();
                      },
                    );
                  }
                },
              ),
            };
          },
        ),
      ),
    );
  }
}

class _InitialPage extends StatelessWidget {
  const _InitialPage();

  @override
  Widget build(BuildContext context) {
    return const Scaffold();
  }
}

class _LoadingPage extends StatelessWidget {
  const _LoadingPage();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                LoadingIndicatorWidget(),
                SizedBox(height: 12),
                Text(
                  "Đang tải dữ liệu...",
                  style: TextStyle(fontSize: 16, color: NeutralColor.s700),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorPage extends StatelessWidget {
  const _ErrorPage({required this.message, required this.retry});

  final String message;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message),
            const SizedBox(height: 12),
            ElevatedButton(onPressed: retry, child: const Text('Thử lại')),
          ],
        ).paddingAll(16),
      ),
    );
  }
}

class _SafeInitialPage extends StatelessWidget {
  const _SafeInitialPage();

  @override
  Widget build(BuildContext context) {
    return const Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(),
    );
  }
}

class _SafeLoadingPage extends StatelessWidget {
  const _SafeLoadingPage();

  @override
  Widget build(BuildContext context) {
    return const Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: AppColors.bgPrimary),
        ),
      ),
    );
  }
}

class _SafeErrorPage extends StatelessWidget {
  const _SafeErrorPage({required this.message, required this.retry});

  final String message;
  final VoidCallback retry;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(message),
              const SizedBox(height: 12),
              ElevatedButton(onPressed: retry, child: const Text('Thử lại')),
            ],
          ),
        ),
      ),
    );
  }
}
