import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/overlays/app_snackbar.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/app_validators.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';
import 'package:kira/core/widgets/app_text_form_field.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:kira/features/auth/data/models/paramaters/reset_password_params.dart';
import 'package:material_ui/material_ui.dart';

class ResetPasswordView extends StatefulWidget {
  final String email;
  final String resetToken;
  const ResetPasswordView({
    super.key,
    required this.email,
    required this.resetToken,
  });
  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  late final TextEditingController newPasswordController;
  late final TextEditingController confirmPasswordController;
  late final GlobalKey<FormState> formKey;
  @override
  void initState() {
    newPasswordController = TextEditingController();
    confirmPasswordController = TextEditingController();
    formKey = GlobalKey<FormState>();

    super.initState();
  }

  @override
  void dispose() {
    newPasswordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop(context);
          },
          icon: SvgPicture.asset(Assets.iconsArrowBack, height: 28),
        ),
        title: const Text("تغيير كلمة المرور", style: AppTextStyle.bold22),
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
                              const Gap(34),
                              SvgPicture.asset(
                                Assets.illustrationsPasswordIllustration,
                              ),
                              const Gap(42),

                              const Gap(6),

                              Align(
                                alignment: AlignmentGeometry.centerRight,
                                child: Text(
                                  "كلمة المرور الجديدة",
                                  style: AppTextStyle.semiBold20.copyWith(
                                    color: AppColors.primary,
                                    // fontSize: 18,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              const Gap(4),
                              AppTextFormField(
                                enabled: !state.isBusy,
                                textInputAction: TextInputAction.next,
                                keyboardType: TextInputType.text,
                                label: "كلمة المرور الجديدة",
                                isPasswordField: true,
                                controller: newPasswordController,
                                validator:
                                    AppValidator.signupPasswordValidator(),
                              ),
                              const Gap(6),
                              Align(
                                alignment: AlignmentGeometry.centerRight,
                                child: Text(
                                  "تأكيد كلمة المرور",
                                  style: AppTextStyle.semiBold20.copyWith(
                                    color: AppColors.primary,
                                    // fontSize: 18,
                                  ),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                              const Gap(4),
                              AppTextFormField(
                                enabled: !state.isBusy,
                                textInputAction: TextInputAction.done,
                                keyboardType: TextInputType.text,
                                label: "تأكيد كلمة المرور",
                                isPasswordField: true,
                                controller: confirmPasswordController,
                                validator:
                                    AppValidator.confirmPasswordValidator(
                                      originalPasswordGetter: () =>
                                          newPasswordController.text,
                                    ),
                              ),
                            ],
                          ),
                          BlocBuilder<AuthCubit, AuthState>(
                            builder: (context, state) {
                              return AppButtons(
                                isLoading: state.isLoading(
                                  AuthAction.resetPassword,
                                ),
                                onPressed: state.isBusy
                                    ? null
                                    : () async {
                                        if (formKey.currentState!.validate()) {
                                          final params = ResetPasswordParams(
                                            newPassword:
                                                newPasswordController.text,
                                            confirmPassword:
                                                confirmPasswordController.text,
                                            email: widget.email,
                                            resetToken: widget.resetToken,
                                          );

                                          final isSeccess = await context
                                              .read<AuthCubit>()
                                              .resetPassword(params);
                                          if (isSeccess && context.mounted) {
                                            context.go(AppRoutes.login);
                                          }
                                        }
                                      },
                                child: const Text(
                                  "تغيير كلمة المرور",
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
