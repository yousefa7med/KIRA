import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/config/arguments/reset_password_otp_arguments.dart';
import 'package:kira/core/config/arguments/send_otp_arguments.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/navigations/navigations.dart';
import 'package:kira/core/overlays/app_snackbar.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/app_validators.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';
import 'package:kira/core/widgets/app_text_form_field.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:material_ui/material_ui.dart';

class ChangePasswordView extends StatefulWidget {
  const ChangePasswordView({super.key, this.email});
  final String? email;
  @override
  State<ChangePasswordView> createState() => _ChangePasswordViewState();
}

class _ChangePasswordViewState extends State<ChangePasswordView> {
  late final TextEditingController emailController;
  late final GlobalKey<FormState> formKey;
  @override
  void initState() {
    emailController = TextEditingController(text: widget.email);
    formKey = GlobalKey<FormState>();

    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            AppNavigation.pop(context);
          },
          icon: SvgPicture.asset(Assets.iconsArrowBack, height: 28),
        ),
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constrains) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constrains.maxHeight - 100,
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: BlocConsumer<AuthCubit, AuthState>(
                  listenWhen: (previous, current) => current is AuthFailure,
                  listener: (context, state) {
                    appSnackBar(
                      context,
                      (state as AuthFailure).message,
                      state: SnakeBarState.error,
                    );
                  },
                  builder: (context, state) {
                    return Form(
                      key: formKey,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            children: [
                              const Gap(42),
                              SvgPicture.asset(
                                Assets.illustrationsEmailIllustration,
                              ),
                              const Gap(32),
                              Text(
                                "أدخل بريدك الإلكتروني وسنرسل إليك رمز تحقق (OTP) لإعادة تعيين كلمة المرور.",
                                style: AppTextStyle.semiBold16.copyWith(
                                  color: AppColors.lightGrey,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const Gap(16),
                              Align(
                                alignment: AlignmentGeometry.centerRight,
                                child: Text(
                                  "البريد الالكتروني",
                                  style: AppTextStyle.semiBold20.copyWith(
                                    color: AppColors.primary,
                                    // fontSize: 18,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              const Gap(4),
                              AppTextFormField(
                                label: " البريد الالكتروني الخاص بك",
                                controller: emailController,
                                validator: AppValidator.emailValidator(),
                                enabled: !state.isBusy,
                              ),
                              const Gap(4),

                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'تذكرت كلمة المرور؟ ',
                                    style: AppTextStyle.semiBold12.copyWith(
                                      color: AppColors.line,
                                    ),
                                  ),

                                  GestureDetector(
                                    onTap: () {
                                      AppNavigation.pop(context);
                                    },
                                    child: Text(
                                      'تسجيل الدخول',
                                      style: AppTextStyle.bold12.copyWith(
                                        color: AppColors.primary,
                                        decoration: TextDecoration.underline,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          BlocBuilder<AuthCubit, AuthState>(
                            builder: (context, state) {
                              return AppButtons(
                                isLoading: state.isLoading(
                                  AuthAction.changePassword,
                                ),
                                onPressed: state.isBusy
                                    ? null
                                    : () async {
                                        // if (formKey.currentState!.validate()) {
                                        //   log("true");
                                        //   final result = await context
                                        //       .read<AuthCubit>()
                                        //       .requestChangePasswordOTP(
                                        //         emailController.text,
                                        //       );
                                        //   if (result != null) {
                                        //     AppNavigation.pushName(
                                        //       context: context,
                                        //       route: AppRoutes.otp,
                                        //       argument: result,
                                        //     );
                                        //   }
                                        // }
                                        AppNavigation.pushName(
                                          context: context,
                                          route: AppRoutes.otp,
                                          argument: SendOtpArguments(
                                            email: "dfsfdsfsdf@gmail.com",
                                            remainingSeconds: 10,
                                          ),
                                        );
                                      },
                                child: const Text(
                                  "إرسال رمز التحقق",
                                  style: AppTextStyle.semiBold18,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
