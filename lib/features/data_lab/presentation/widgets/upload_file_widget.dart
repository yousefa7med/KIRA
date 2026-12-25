import 'dart:math';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kira/features/data_lab/controller/data_lab_cubit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';

/// File upload area matching the Figma design (node 580:732).
///
/// A dashed-bordered drop zone that triggers [onPressed] when tapped.
/// Shows a configurable [icon] with an overlaid arrow-down indicator and an
/// instructional [text] centered below.
class UploadFileWidget extends StatefulWidget {
  const UploadFileWidget({super.key});

  @override
  State<UploadFileWidget> createState() => _UploadFileWidgetState();
}

class _UploadFileWidgetState extends State<UploadFileWidget> {
  String text = "ارفع .csv أو .xlsx فقط، اقل من 20 ميجا";
  String? fileName;
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () async {
        await onPressed(context);
      },
      borderRadius: BorderRadius.circular(16),
      child: _DashedBorder(
        color: AppColors.line,
        strokeWidth: 3,
        dashWidth: 7,
        dashGap: 5,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          decoration: const BoxDecoration(color: AppColors.white),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                fileName == null ? Assets.iconsUploadFile : _getFileIcon(),
                height: 80,
                colorFilter: const ColorFilter.mode(
                  AppColors.primary,
                  BlendMode.srcIn,
                ),
                fit: BoxFit.contain,
              ),
              const Gap(12),
              Text(
                fileName ?? text,
                style: AppTextStyle.bold20.copyWith(color: AppColors.primary),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> onPressed(BuildContext context) async {
    final prevFileName = fileName;
    fileName = await context.read<DataLabCubit>().pickFile();
    if (fileName != prevFileName) {
      setState(() {});
    }
  }

  String _getFileIcon() {
    final extension = fileName!.trim().split('.').last.toLowerCase();

    switch (extension) {
      case 'csv':
        return Assets.iconsCsvFile;
      case 'xls':
        return Assets.iconsXlsFile;
      case 'xlsx':
        return Assets.iconsXlsxFile;
      default:
        return Assets.iconsUploadFile;
    }
  }
}

/// Paints a dashed rounded-rectangle border around [child].
class _DashedBorder extends StatelessWidget {
  const _DashedBorder({
    required this.child,
    required this.color,
    this.strokeWidth = 2.0,
    this.dashWidth = 7.0,
    this.dashGap = 5.0,
    this.borderRadius = BorderRadius.zero,
  });

  final Widget child;
  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashGap;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return CustomPaint(
          size: constraints.biggest,
          painter: _DashedBorderPainter(
            color: color,
            strokeWidth: strokeWidth,
            dashWidth: dashWidth,
            dashGap: dashGap,
            borderRadius: borderRadius,
          ),
          child: child,
        );
      },
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  _DashedBorderPainter({
    required this.color,
    required this.strokeWidth,
    required this.dashWidth,
    required this.dashGap,
    required this.borderRadius,
  });

  final Color color;
  final double strokeWidth;
  final double dashWidth;
  final double dashGap;
  final BorderRadius borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final r = borderRadius.topLeft.x
        .clamp(0.0, size.shortestSide / 2)
        .toDouble();

    // Top edge
    _drawDashedLine(canvas, Offset(r, 0), Offset(size.width - r, 0), paint);
    // Right edge
    _drawDashedLine(
      canvas,
      Offset(size.width, r),
      Offset(size.width, size.height - r),
      paint,
    );
    // Bottom edge
    _drawDashedLine(
      canvas,
      Offset(size.width - r, size.height),
      Offset(r, size.height),
      paint,
    );
    // Left edge
    _drawDashedLine(canvas, Offset(0, size.height - r), Offset(0, r), paint);
  }

  void _drawDashedLine(Canvas canvas, Offset start, Offset end, Paint paint) {
    final dx = end.dx - start.dx;
    final dy = end.dy - start.dy;
    final dist = sqrt(dx * dx + dy * dy);
    if (dist == 0) return;

    final ux = dx / dist;
    final uy = dy / dist;

    double t = 0;
    while (t < dist) {
      final dashEnd = (t + dashWidth).clamp(0.0, dist).toDouble();
      canvas.drawLine(
        Offset(start.dx + ux * t, start.dy + uy * t),
        Offset(start.dx + ux * dashEnd, start.dy + uy * dashEnd),
        paint,
      );
      t = dashEnd + dashGap;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedBorderPainter old) {
    return old.color != color ||
        old.strokeWidth != strokeWidth ||
        old.dashWidth != dashWidth ||
        old.dashGap != dashGap ||
        old.borderRadius != borderRadius;
  }
}
