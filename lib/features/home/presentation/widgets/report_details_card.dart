import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/features/home/data/models/report_details.dart';
import 'package:material_ui/material_ui.dart';

class ReportDetailsCard extends StatelessWidget {
  final ReportDetails details;
  final ValueChanged<String>? onTap;

  const ReportDetailsCard({super.key, required this.details, this.onTap});

  @override
  Widget build(BuildContext context) {
    final statusColor = details.isCompleted
        ? AppColors.success
        : AppColors.warning;

    final statusBackground = details.isCompleted
        ? AppColors.successTint
        : AppColors.warningTint;

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
        side: const BorderSide(color: AppColors.line, width: 1.5),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap == null ? null : () => onTap!(details.reportId),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(statusColor, statusBackground),
              const Gap(4),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  details.fileName,
                  style: AppTextStyle.regular12.copyWith(
                    color: AppColors.lightGrey,
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ),
              const Gap(4),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Color statusColor, Color statusBackground) {
    return Row(
      textDirection: TextDirection.ltr,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
          decoration: BoxDecoration(
            color: statusBackground,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: statusColor, width: 1),
          ),
          child: Text(
            details.isCompleted ? 'مكتمل' : 'قيد المعالجة',
            style: AppTextStyle.medium12.copyWith(color: statusColor),
          ),
        ),
        const Spacer(),
        Expanded(
          child: Text(
            details.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.right,
            style: AppTextStyle.medium16,
          ),
        ),
      ],
    );
  }

  Widget _buildFooter() {
    return Row(
      textDirection: TextDirection.ltr,
      children: [
        SvgPicture.asset(
          Assets.iconsArrowLeft,
          colorFilter: const ColorFilter.mode(
            AppColors.lightGrey,
            BlendMode.srcIn,
          ),
        ),
        const Spacer(),
        Text(
          details.date,
          style: AppTextStyle.regular14.copyWith(color: AppColors.lightGrey),
          textAlign: TextAlign.right,
        ),
      ],
    );
  }

  // String _formatDate(DateTime date) {
  //   const months = [
  //     'يناير',
  //     'فبراير',
  //     'مارس',
  //     'أبريل',
  //     'مايو',
  //     'يونيو',
  //     'يوليو',
  //     'أغسطس',
  //     'سبتمبر',
  //     'أكتوبر',
  //     'نوفمبر',
  //     'ديسمبر',
  //   ];

  //   return '${months[date.month - 1]}-${date.year}';
  // }
}
