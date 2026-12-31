import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/overlays/app_snackbar.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/app_validators.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';
import 'package:kira/core/widgets/app_text_form_field.dart';
import 'package:kira/features/auth/presentation/widgets/app_dropdown_menu.dart';
import 'package:kira/features/data_lab/controller/data_lab_cubit.dart';
import 'package:kira/features/data_lab/data/models/upload_data_param.dart';
import 'package:kira/features/data_lab/presentation/widgets/upload_file_widget.dart';
import 'package:material_ui/material_ui.dart';

class UploadDataForm extends StatefulWidget {
  const UploadDataForm({super.key});

  @override
  State<UploadDataForm> createState() => _UploadDataFormState();
}

class _UploadDataFormState extends State<UploadDataForm> {
  late final TextEditingController dataSetNameController;
  late final TextEditingController industryController;
  late final TextEditingController businessDomainController;
  late final TextEditingController countryNameController;

  late final GlobalKey<FormState> formKey;

  final List<String> industries = [
    'العقارات',
    'السلع الاستهلاكية سريعة التداول',
    'الطاقة',
    'الأغذية والمشروبات',
    'الإعلام والترفيه',
  ];

  final List<String> businessDomains = [
    'المبيعات',
    'التسويق',
    'المالية',
    'العمليات',
    'إدارة العملاء',
    'المخزون',
  ];
  @override
  void initState() {
    final cubit = context.read<DataLabCubit>();

    industryController = TextEditingController(text: cubit.params?.industry);
    businessDomainController = TextEditingController(
      text: cubit.params?.businessdomain,
    );
    dataSetNameController = TextEditingController(
      text: cubit.params?.dataSetName,
    );
    countryNameController = TextEditingController(
      text: cubit.params?.countryName,
    );

    formKey = GlobalKey<FormState>();

    super.initState();
  }

  @override
  void dispose() {
    industryController.dispose();
    businessDomainController.dispose();
    countryNameController.dispose();
    dataSetNameController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: BlocListener<DataLabCubit, DataLabState>(
        listenWhen: (previous, current) =>
            current is FilePickingError || current is DataUploadingError,

        listener: (context, state) {
          if (state is FilePickingError) {
            appSnackBar(context, state.msg, state: SnakeBarState.error);
          } else if (state is DataUploadingError) {
            appSnackBar(context, state.msg, state: SnakeBarState.error);
          }
        },
        child: Scaffold(
          appBar: AppBar(
            leading: Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: GestureDetector(
                onTap: () => context.pop(),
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
                    constraints: BoxConstraints(
                      minHeight: constrains.maxHeight,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Form(
                            key: formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  "اسم مجموعة البيانات",
                                  style: AppTextStyle.semiBold20.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                const Gap(4),
                                AppTextFormField(
                                  enabled: true,

                                  label: "اسم مجموعة البيانات",
                                  controller: dataSetNameController,
                                  keyboardType: TextInputType.text,
                                  textInputAction: TextInputAction.next,
                                  validator: AppValidator.jobTitleValidator(),
                                ),
                                const Gap(6),

                                Text(
                                  "مجال العمل",
                                  style: AppTextStyle.semiBold20.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                const Gap(4),
                                AppDropDownMenu(
                                  enabled: true,
                                  items: industries,
                                  hintText: "مجال العمل (Industry)",
                                  controller: industryController,
                                  validator: AppValidator.industryValidator(),
                                ),
                                const Gap(6),
                                Text(
                                  "النشاط التجاري",
                                  style: AppTextStyle.semiBold20.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                const Gap(4),
                                AppDropDownMenu(
                                  enabled: true,
                                  items: businessDomains,
                                  hintText: "النشاط التجاري (Business Domain)",
                                  controller: businessDomainController,
                                  validator:
                                      AppValidator.businessDomainValidator(),
                                ),
                                const Gap(6),
                                Text(
                                  "البلد",
                                  style: AppTextStyle.semiBold20.copyWith(
                                    color: AppColors.primary,
                                  ),
                                ),
                                const Gap(4),
                                AppTextFormField(
                                  enabled: true,

                                  label: "اسم البلد",
                                  controller: countryNameController,
                                  keyboardType: TextInputType.text,
                                  textInputAction: TextInputAction.done,
                                  validator: AppValidator.jobTitleValidator(),
                                ),
                                const Gap(16),
                                const UploadFileWidget(),
                              ],
                            ),
                          ),
                          Column(
                            children: [
                              AppButtons(
                                child: const Text(
                                  "التالي",
                                  style: AppTextStyle.semiBold18,
                                ),
                                onPressed: () async {
                                  if (formKey.currentState!.validate()) {
                                    final cubit = context.read<DataLabCubit>();
                                    if (cubit.file != null) {
                                      cubit.params = UploadDataParam(
                                        dataSetName: dataSetNameController.text,
                                        industry: industryController.text,
                                        businessdomain:
                                            businessDomainController.text,
                                        countryName: countryNameController.text,
                                      );
                                      final isSuccessed = await cubit
                                          .uploadData();

                                      if (isSuccessed && context.mounted) {
                                        context.pushNamed(
                                          AppRoutesNames.aiProgressView,
                                        );
                                      }
                                    }
                                  }
                                },
                              ),
                              const Gap(80),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
