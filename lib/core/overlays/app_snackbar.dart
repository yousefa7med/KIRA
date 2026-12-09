import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:material_ui/material_ui.dart';

enum SnakeBarState { success, warning, error }

void appSnackBar(BuildContext context, String message, {SnakeBarState? state}) {
  final messenger = ScaffoldMessenger.of(context);
  messenger
    ..clearSnackBars()
    ..showSnackBar(
      SnackBar(
        backgroundColor: switch (state) {
          SnakeBarState.success => AppColors.success,
          SnakeBarState.warning => AppColors.warning2,
          SnakeBarState.error => AppColors.error,
          null => AppColors.grey,
        },
        duration: const Duration(seconds: 2),
        content: Text(
          message,
          style: AppTextStyle.medium14.copyWith(color: AppColors.white),
          textAlign: TextAlign.center,
        ),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),

        margin: const EdgeInsets.only(right: 30, left: 30, bottom: 30),
        elevation: 6,
      ),
    );
}
