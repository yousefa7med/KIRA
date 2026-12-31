import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';
import 'package:kira/features/auth/presentation/widgets/multi_choice_chips.dart';
import 'package:kira/features/data_lab/presentation/widgets/upload_logo_widget.dart';
import 'package:material_ui/material_ui.dart';

class KpisAndLogoForm extends StatefulWidget {
  const KpisAndLogoForm({super.key});

  @override
  State<KpisAndLogoForm> createState() => _KpisAndLogoFormState();
}

class _KpisAndLogoFormState extends State<KpisAndLogoForm> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: GestureDetector(
            onTap: () => context.goNamed(AppRoutesNames.home),
            child: SvgPicture.asset(
              Assets.iconsArrowBack,
              colorFilter: const ColorFilter.mode(
                AppColors.darkGreen,
                BlendMode.srcIn,
              ),
            ),
          ),
        ),
        leadingWidth: 48,
      ),

      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constrains) {
            return SingleChildScrollView(
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constrains.maxHeight),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        const Text(
                          "تأكيد مؤشرات العمل (KPIs)",
                          style: AppTextStyle.semiBold20,
                        ),
                        const Gap(4),
                        Text(
                          "اختر بحد اقصيي 4",
                          style: AppTextStyle.medium14.copyWith(
                            color: AppColors.lightGrey,
                          ),
                        ),

                        const Gap(10),
                        const MultiChoiceChips(options: []),
                        const UploadLogoWidget(),
                      ],
                    ),
                    Column(
                      children: [
                        AppButtons(
                          child: const Text(
                            "التالي",
                            style: AppTextStyle.semiBold18,
                          ),
                          onPressed: () {},
                        ),
                        const Gap(80),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
