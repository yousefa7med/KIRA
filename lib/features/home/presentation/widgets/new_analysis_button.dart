import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/App_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:material_ui/material_ui.dart';

class NewAnalysisButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const NewAnalysisButton({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: AppColors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(33),
          ),
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('تحليل جديد', style: AppTextStyle.medium20),
            const Gap(10),
            SvgPicture.asset(Assets.iconsPlus, width: 26),
          ],
        ),
      ),
    );
  }
}
