import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/overlays/app_snackbar.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:kira/features/auth/data/models/paramaters/validate_otp_params.dart';
import 'package:kira/features/auth/data/models/response/otp_request_response.dart';
import 'package:kira/features/auth/presentation/widgets/otp_field.dart';
import 'package:material_ui/material_ui.dart';

class OtpView extends StatefulWidget {
  const OtpView({super.key, required this.arguments, required this.email});
  final OtpRequestResponse arguments;
  final String email;

  @override
  State<OtpView> createState() => _OtpViewState();
}

class _OtpViewState extends State<OtpView> {
  String code = "";
  @override
  Widget build(BuildContext context) {
    log(widget.arguments.retryAfterSeconds.toString());
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            context.pop(context);
          },
          icon: SvgPicture.asset(Assets.iconsArrowBack, height: 28),
        ),
      ),
      body: BlocListener<AuthCubit, AuthState>(
        listenWhen: (previous, current) => current is AuthFailure,
        listener: (context, state) {
          appSnackBar(
            context,
            (state as AuthFailure).message,
            state: SnakeBarState.error,
          );
        },
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constrains) => SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constrains.maxHeight - 100,
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          const Gap(42),
                          SvgPicture.asset(Assets.illustrationsOTPIllustration),
                          const Gap(34),

                          const Text(
                            "لقد ارسلنا رمز تأكيدي الي بريدك يرجي التحقق من البريد ",
                            style: AppTextStyle.semiBold24,
                            textAlign: TextAlign.center,
                          ),
                          const Gap(4),
                          Text(
                            widget.email,
                            style: AppTextStyle.regular16.copyWith(
                              color: AppColors.grey,
                            ),
                          ),
                          const Gap(34),
                          BlocBuilder<AuthCubit, AuthState>(
                            builder: (context, state) {
                              return OtpField(
                                enabled: !state.isLoading(
                                  AuthAction.validateOtp,
                                ),
                                onChanged: (value) {
                                  code = value;
                                  log(value);
                                },
                                onCompleted: (otp) async {
                                  final resetToken = await context
                                      .read<AuthCubit>()
                                      .validateOtp(
                                        ValidateOtpParams(
                                          code: otp,
                                          email: widget.email,
                                        ),
                                      );
                                  if (resetToken != null && context.mounted) {
                                    context.pushNamed(
                                      AppRoutesNames.resetPassword,
                                      extra: {
                                        "email": widget.email,
                                        "resetToken": resetToken,
                                      },
                                    );
                                  }
                                },
                              );
                            },
                          ),
                          const Gap(8),
                          ResendOtp(
                            durationInSeconds:
                                widget.arguments.retryAfterSeconds,
                            requestNewOtp: () async {
                              final r = await context
                                  .read<AuthCubit>()
                                  .resendOtp(widget.email);

                              return r!.retryAfterSeconds;
                            },
                          ),
                          const Gap(48),
                        ],
                      ),
                      BlocBuilder<AuthCubit, AuthState>(
                        builder: (context, state) {
                          return AppButtons(
                            isLoading: state.isLoading(AuthAction.validateOtp),
                            onPressed: state.isBusy
                                ? null
                                : () async {
                                    final resetToken = await context
                                        .read<AuthCubit>()
                                        .validateOtp(
                                          ValidateOtpParams(
                                            code: code,
                                            email: widget.email,
                                          ),
                                        );
                                    if (resetToken != null && context.mounted) {
                                      context.pushNamed(
                                        AppRoutesNames.resetPassword,
                                      );
                                    }
                                  },
                            child: const Text(
                              "تأكيد",
                              style: AppTextStyle.semiBold18,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ResendOtp extends StatefulWidget {
  const ResendOtp({
    super.key,
    required this.durationInSeconds,
    required this.requestNewOtp,
  });
  final int durationInSeconds;
  final Future<int?> Function() requestNewOtp;
  @override
  State<ResendOtp> createState() => _ResendOtpState();
}

class _ResendOtpState extends State<ResendOtp> {
  Timer? _timer;
  late DateTime _endTime;
  late int _remainingSeconds;
  late bool enabled;
  @override
  void initState() {
    enabled = widget.durationInSeconds == 0 ? true : false;
    _startCountDown(widget.durationInSeconds);
    super.initState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startCountDown(int seconds) {
    _timer?.cancel();
    _endTime = DateTime.now().add(Duration(seconds: seconds));
    _updateRemainingTime();

    _timer = Timer.periodic(
      const Duration(seconds: 1),
      (_) => _updateRemainingTime(),
    );
  }

  void _updateRemainingTime() {
    final remaining = _endTime.difference(DateTime.now()).inSeconds;

    if (!mounted) return;

    setState(() {
      _remainingSeconds = remaining > 0 ? remaining : 0;

      if (remaining > 0) {
        _remainingSeconds = remaining;
      } else {
        _remainingSeconds = 0;
        enabled = true;
      }
    });

    if (_remainingSeconds == 0) {
      _timer?.cancel();
    }
  }

  String get _formattedTime {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentGeometry.centerRight,
      child: TextButton(
        onPressed: enabled
            ? () async {
                final newRemainingSeconds = await widget.requestNewOtp();
                _startCountDown(newRemainingSeconds ?? 0);
              }
            : null,
        style: TextButton.styleFrom(
          padding: EdgeInsets.zero,
          minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: enabled
            ? const Text(
                " إعادة إرسال رمز التحقق",
                style: AppTextStyle.medium14,
              )
            : Row(
                children: [
                  const Text(
                    "إعادة الارسال خلال: ",
                    style: AppTextStyle.medium14,
                  ),
                  Text(_formattedTime, style: AppTextStyle.medium14),
                ],
              ),
      ),
    );
  }
}
