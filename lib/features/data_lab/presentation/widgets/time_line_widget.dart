import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/features/data_lab/data/models/time_line_step.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/App_text_style.dart';

class TimelineWidget extends StatelessWidget {
  final List<TimelineStep> steps;

  const TimelineWidget({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];

        return _TimelineItem(
          step: step,
          isCompleted: step.number < steps.length,
          isActive: step.number == steps.length,
          isLast: index == steps.length - 1,
        );
      }),
    );
  }
}

class _TimelineItem extends StatelessWidget {
  final TimelineStep step;
  final bool isCompleted;
  final bool isActive;
  final bool isLast;

  const _TimelineItem({
    required this.step,
    required this.isCompleted,
    required this.isActive,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Column(
            children: [
              Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted ? AppColors.primary : AppColors.white,
                  border: Border.all(color: AppColors.primary, width: 2),
                ),
                alignment: Alignment.center,
                child: isCompleted
                    ? SvgPicture.asset(Assets.iconsCheck, height: 21)
                    : Center(
                        child: Text(
                          '${step.number}',
                          style: AppTextStyle.regular20.copyWith(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
              ),
              if (!isLast)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2.0),
                    child: Container(width: 2, color: AppColors.primary),
                  ),
                ),
            ],
          ),

          const Gap(10),

          // Step information
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: AppTextStyle.semiBold20.copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                  const Gap(2),
                  Text(
                    step.subtitle,
                    style: AppTextStyle.regular16.copyWith(
                      color: AppColors.lightGrey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
