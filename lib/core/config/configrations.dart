import 'package:go_router/go_router.dart';
import 'package:kira/core/di/di.dart';
import 'package:kira/features/auth/presentation/views/change_password_view.dart';
import 'package:kira/features/auth/presentation/views/reset_password_view.dart';
import 'package:kira/features/auth/presentation/views/otp_view.dart';
import 'package:kira/features/auth/presentation/views/splash_view.dart';
import 'package:kira/features/data_lab/controller/data_lab_cubit.dart';
import 'package:kira/features/data_lab/presentation/views/ai_progress_view.dart';
import 'package:kira/features/data_lab/presentation/views/kpis_and_logo_form.dart';
import 'package:kira/features/data_lab/presentation/views/upload_data_form.dart';
import 'package:kira/features/home/controller/cubit/home_cubit.dart';
import 'package:kira/features/home/presentation/views/home_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:kira/features/auth/presentation/views/login_view.dart';
import 'package:kira/features/auth/presentation/views/signup_step_one_view.dart';
import 'package:kira/features/auth/presentation/views/signup_step_three_view.dart';
import 'package:kira/features/auth/presentation/views/signup_step_two_view.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.aiProgressView,
    routes: [
      GoRoute(
        name: AppRoutesNames.splash,
        path: AppRoutes.splash,
        builder: (context, state) => const SplashView(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (context) => getIt<AuthCubit>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            name: AppRoutesNames.login,
            path: AppRoutes.login,
            builder: (context, state) => const LoginView(),
          ),
          GoRoute(
            name: AppRoutesNames.signupStep1,
            path: AppRoutes.signupStep1,
            builder: (context, state) => const SignupStepOneView(),
          ),
          GoRoute(
            name: AppRoutesNames.signupStep2,
            path: AppRoutes.signupStep2,
            builder: (context, state) => const SignupStepTwoView(),
          ),
          GoRoute(
            name: AppRoutesNames.signupStep3,
            path: AppRoutes.signupStep3,
            builder: (context, state) => const SignupStepThreeView(),
          ),
          GoRoute(
            name: AppRoutesNames.changePassword,
            path: AppRoutes.changePassword,
            builder: (context, state) {
              final email = state.extra as String?;
              return ChangePasswordView(email: email);
            },
          ),
          GoRoute(
            name: AppRoutesNames.resetPassword,
            path: AppRoutes.resetPassword,
            builder: (context, state) {
              final extra = state.extra as Map<String, String>;

              return ResetPasswordView(
                email: extra["email"]!,
                resetToken: extra["resetToken"]!,
              );
            },
          ),
          GoRoute(
            name: AppRoutesNames.otp,
            path: AppRoutes.otp,
            builder: (context, state) {
              final extra = state.extra as Map<String, dynamic>;

              return OtpView(
                arguments: extra["otpResponse"],
                email: extra["email"],
              );
            },
          ),
        ],
      ),

      ShellRoute(
        builder: (context, state, child) {
          return BlocProvider(
            create: (context) => getIt<DataLabCubit>(),
            child: child,
          );
        },
        routes: [
          GoRoute(
            name: AppRoutesNames.uploadDataForm,
            path: AppRoutes.uploadDataForm,
            builder: (context, state) => const UploadDataForm(),
          ),
          GoRoute(
            name: AppRoutesNames.aiProgressView,
            path: AppRoutes.aiProgressView,
            builder: (context, state) => const AiProgressView(),
          ),
          GoRoute(
            name: AppRoutesNames.kpisAndLogoForm,
            path: AppRoutes.kpisAndLogoForm,
            builder: (context, state) => const KpisAndLogoForm(),
          ),
        ],
      ),

      GoRoute(
        name: AppRoutesNames.home,
        path: AppRoutes.home,
        builder: (context, state) {
          return BlocProvider(
            create: (context) => getIt<HomeCubit>()..getReportDetails(""),
            child: const HomeView(),
          );
        },
      ),
    ],
  );
}

abstract class AppRoutesNames {
  static const String login = 'login';
  static const String otp = 'otp';
  static const String splash = 'splash';
  static const String changePassword = 'changePassword';
  static const String resetPassword = 'resetPassword';
  static const String home = 'home';
  static const String signupStep1 = 'signupStep1';
  static const String signupStep2 = 'signupStep2';
  static const String signupStep3 = 'signupStep3';
  static const String uploadDataForm = 'upload-data-form';
  static const String aiProgressView = 'ai-progress-view';
  static const String kpisAndLogoForm = 'kpis-and-logo-form';
}

abstract class AppRoutes {
  static const String login = '/auth/login';
  static const String signupStep1 = '/auth/signup-step-1';
  static const String signupStep2 = '/auth/signup-step-2';
  static const String signupStep3 = '/auth/signup-step-3';
  static const String otp = '/auth/otp';
  static const String changePassword = '/auth/change-password';
  static const String resetPassword = '/auth/reset-password';

  static const String uploadDataForm = '/data-lab/upload-data-form';
  static const String splash = '/splash';
  static const String home = '/home';
  static const String aiProgressView = '/data-lab/ai-progress-view';
  static const String kpisAndLogoForm = '/data-lab/kpis-and-logo-form';
}
