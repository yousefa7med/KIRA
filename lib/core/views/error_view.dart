import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/network/errors/failure.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';

class ErrorView extends StatefulWidget {
  const ErrorView({super.key, required this.onPressed, required this.failure});
  final void Function() onPressed;
  final Failure failure;

  @override
  State<ErrorView> createState() => _ErrorViewState();
}

class _ErrorViewState extends State<ErrorView> {
  late final String illustration;
  @override
  void initState() {
    switch (widget.failure) {
      case ServerFailure():
        illustration = Assets.illustrationsServerError;
      case NetworkFailure():
        illustration = Assets.illustrationsNoInternetConnection;

      default:
        illustration = Assets.illustrationsError;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return ConstrainedBox(
            constraints: BoxConstraints(maxHeight: constraints.maxHeight),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(illustration),
                    const Gap(36),
                    Text(
                      widget.failure.message,
                      style: AppTextStyle.semiBold24.copyWith(
                        color: AppColors.lightGrey,
                      ),
                    ),
                  ],
                ),
                AppButtons(
                  onPressed: widget.onPressed,
                  child: const Text(
                    "إعادة المحاولة",
                    style: AppTextStyle.semiBold20,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
