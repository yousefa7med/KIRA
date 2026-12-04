import 'dart:async';
import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/config/arguments/reset_password_otp_arguments.dart';
import 'package:kira/core/config/arguments/send_otp_arguments.dart';
import 'package:kira/core/navigations/navigations.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:kira/features/auth/presentation/widgets/otp_field.dart';
import 'package:material_ui/material_ui.dart';

class OtpView extends StatelessWidget {
  const OtpView({super.key, required this.arguments});
  final SendOtpArguments arguments;
  @override
  Widget build(BuildContext context) {
    log(arguments.remainingSeconds.toString());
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
                          arguments.email,
                          style: AppTextStyle.regular16.copyWith(
                            color: AppColors.grey,
                          ),
                        ),
                        const Gap(34),
                        BlocBuilder<AuthCubit, AuthState>(
                          builder: (context, state) {
                            return OtpField(
                              enabled: !state.isLoading(AuthAction.vetifyOtp),
                              onChanged: (value) {
                                print(value);
                              },
                              onCompleted: (otp) {
                                log('Complete OTP: $otp');
                              },
                            );
                          },
                        ),
                        const Gap(8),
                        ResendOtp(
                          durationInSeconds: arguments.remainingSeconds,
                          requestNewOtp: () async {
                            return await context.read<AuthCubit>().resendOtp(
                              arguments.email,
                            );
                          },
                        ),
                        const Gap(48),
                      ],
                    ),
                    BlocBuilder<AuthCubit, AuthState>(
                      builder: (context, state) {
                        return AppButtons(
                          isLoading: state.isLoading(AuthAction.vetifyOtp),
                          onPressed: state.isBusy ? null : () {},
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
                _startCountDown(newRemainingSeconds??0);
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
