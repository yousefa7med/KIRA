import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';

class NoInternetConnectionView extends StatelessWidget {
  const NoInternetConnectionView({super.key, required this.onPressed});
  final void Function() onPressed;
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
                    SvgPicture.asset(Assets.illustrationsNoInternetConnection),
                    const Gap(36),
                    Text(
                      "لا يوجد اتصال بالانترنت",
                      style: AppTextStyle.semiBold24.copyWith(
                        color: AppColors.lightGrey,
                      ),
                    ),
                  ],
                ),
                AppButtons(
                  onPressed: onPressed,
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
