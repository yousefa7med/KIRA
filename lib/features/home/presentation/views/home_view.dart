import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/overlays/app_snackbar.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/features/home/controller/cubit/home_cubit.dart';
import 'package:kira/features/home/presentation/widgets/new_analysis_button.dart';
import 'package:material_ui/material_ui.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        title: const Text("الصفحة الرئيسية", style: AppTextStyle.semiBold22),
      ),

      body: BlocConsumer<HomeCubit, HomeState>(
        listenWhen: (previous, current) => current is ReportDetailsErrorMsg,
        listener: (context, state) {
          appSnackBar(
            context,
            (state as ReportDetailsErrorMsg).msg,
            state: SnakeBarState.error,
          );
        },
        buildWhen: (previous, current) =>
            current is ReportDetailsLoading ||
            current is ReportDetailsSuccess ||
            current is HomeConnectionError,
        builder: (context, state) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                const Gap(16),
                Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Text(
                    "مرحبا يوسف, ",
                    style: AppTextStyle.semiBold24.copyWith(
                      color: AppColors.darkGreen,
                    ),
                  ),
                ),
                const Gap(14),

                Text(
                  "اكتشف رؤى جديدة وساعد نفسك على اتخاذ قرارات أفضل من خلال بياناتك.",
                  style: AppTextStyle.regular16.copyWith(
                    color: AppColors.lightGrey,
                  ),
                ),
                const Gap(14),
                NewAnalysisButton(onPressed: () {}),
                const Gap(16),
                const Divider(color: AppColors.line, thickness: 1.5),

                const Gap(8),
                const Align(
                  alignment: AlignmentGeometry.centerRight,
                  child: Text("سجل التحليلات", style: AppTextStyle.semiBold16),
                ),
                const Gap(8),
              ],
            ),
          );
        },
      ),
    );
  }
}
