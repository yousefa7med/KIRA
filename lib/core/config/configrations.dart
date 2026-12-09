import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:kira/core/cache_services/object_box/object_box_service.dart';
import 'package:kira/core/config/arguments/send_otp_arguments.dart';
import 'package:kira/core/di/di.dart';
import 'package:kira/features/auth/presentation/flow/auth_flow.dart';
import 'package:kira/features/auth/presentation/views/change_password_view.dart';
import 'package:kira/features/auth/presentation/views/reset_password_view.dart';
import 'package:kira/features/auth/presentation/views/otp_view.dart';
import 'package:kira/features/home/controller/cubit/home_cubit.dart';
import 'package:kira/features/home/data/data_source/local_home_data_source.dart';
import 'package:kira/features/home/data/data_source/remote_home_data_source.dart';
import 'package:kira/features/home/presentation/views/home_view.dart';
import 'package:kira/features/home/repository/home_repository.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/core/transitions/page_route_builder_method.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:kira/features/auth/presentation/views/login_view.dart';
import 'package:kira/features/auth/presentation/views/signup_step_one_view.dart';
import 'package:kira/features/auth/presentation/views/signup_step_three_view.dart';
import 'package:kira/features/auth/presentation/views/signup_step_two_view.dart';

abstract class AppRouter {
  static Route? generateRoute(RouteSettings settings) {
    log(settings.name ?? "nulls");
    switch (settings.name) {
      // case AppRoutes.mainView:
      //   return pageRouteBuilderMethod(
      //     settings: settings,
      //     pageBuilder: (context, animation, secondaryAnimation) =>
      //         const MainView(),
      //   );
      case AppRoutes.authFlow:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => BlocProvider(
            create: (context) => getIt<AuthCubit>(),
            child: AuthFlow(),
          ),
        );
      case AppRoutes.home:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) => BlocProvider(
            create: (context) => HomeCubit(
              homeRepo: HomeRepositoryImp(
                remoteDataSource: RemoteHomeDataSource(dio: Dio()),
                localDataSource: LocalHomeDataSource(
                  objectBox: ObjectBoxService(),
                ),
              ),
            )..getReportDetails(""),
            child: const HomeView(),
          ),
        );

      default:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              const Scaffold(),
        );
    }
  }

  static Route? generateAuthRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              const LoginView(),
        );

      case AppRoutes.signupStep1:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              const SignupStepOneView(),
        );
      case AppRoutes.signupStep2:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              const SignupStepTwoView(),
        );
      case AppRoutes.signupStep3:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              const SignupStepThreeView(),
        );
      case AppRoutes.changePassword:
        final email = settings.arguments as String?;
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              ChangePasswordView(email: email),
        );
      case AppRoutes.resetPassword:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              const ResetPasswordView(),
        );
      case AppRoutes.otp:
        final arguments = settings.arguments as SendOtpArguments;
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              OtpView(arguments: arguments),
        );

      default:
        return pageRouteBuilderMethod(
          settings: settings,
          pageBuilder: (context, animation, secondaryAnimation) =>
              const Scaffold(),
        );
    }
  }
}

abstract class AppRoutes {
  // static const String mainView = '/';
  static const String authFlow = '/';
  static const String login = '/';
  static const String otp = '/otp';
  static const String changePassword = '/changePassword';
  static const String resetPassword = '/resetPassword';
  static const String home = '/home';

  static const String signupStep1 = '/signupStep1';
  static const String signupStep2 = '/signupStep2';
  static const String signupStep3 = '/signupStep3';
}
