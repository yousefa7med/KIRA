
import 'package:go_router/go_router.dart';
import 'package:kira/core/config/configrations.dart';
import 'package:kira/core/overlays/app_snackbar.dart';
import 'package:kira/core/utilities/app_validators.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:kira/core/utilities/App_colors.dart';
import 'package:kira/core/utilities/app_text_style.dart';
import 'package:kira/core/utilities/assets.dart';
import 'package:kira/core/widgets/app_buttons.dart';
import 'package:kira/core/widgets/app_text_form_field.dart';
import 'package:kira/features/auth/controller/cubit/auth_cubit.dart';
import 'package:kira/features/auth/presentation/widgets/app_dropdown_menu.dart';
import 'package:kira/features/auth/presentation/widgets/signup_page_indicator.dart';

class SignupStepThreeView extends StatefulWidget {
  const SignupStepThreeView({super.key});

  @override
  State<SignupStepThreeView> createState() => _SignupStepThreeViewState();
}

class _SignupStepThreeViewState extends State<SignupStepThreeView> {
  late final TextEditingController industrieController;
  late final TextEditingController businessDomainController;
  late final TextEditingController jobTitleController;
  late final TextEditingController companyNameController;

  late final GlobalKey<FormState> formKey;
  List<String> industries = [
    'التجارة والتجزئة',
    'تجارة الجملة والتوزيع',
    'التصنيع والصناعة',
    'الأغذية والمشروبات',
    'المطاعم والكافيهات',
    'التجارة الإلكترونية',
    'العقارات والإنشاءات',
    'الرعاية الصحية',
    'التعليم والتدريب',
    'الخدمات المالية والمحاسبة',
    'البنوك والتأمين',
    'النقل والخدمات اللوجستية',
    'السياحة والضيافة',
    'الزراعة والإنتاج الحيواني',
    'تكنولوجيا المعلومات والبرمجيات',
    'التسويق والإعلان',
    'الاستشارات وخدمات الأعمال',
    'الطاقة والمرافق',
    'الملابس والأزياء',
    'السيارات وقطع الغيار',
    'الأدوية والمستلزمات الطبية',
    'الاتصالات',
    'الخدمات المهنية',
    'الخدمات الشخصية والمنزلية',
    'الإعلام وصناعة المحتوى',
    'الترفيه والرياضة',
    'الاستيراد والتصدير',
    'الموارد البشرية والتوظيف',
  ];
  List<String> businessDomains = [
    'بيع الملابس والأزياء',
    'بيع الأجهزة الإلكترونية',
    'بيع الأثاث والمفروشات',
    'بيع المواد الغذائية',
    'بيع مستحضرات التجميل',
    'بيع الأدوات المنزلية',
    'بيع مواد البناء',
    'بيع قطع غيار السيارات',
    'تجارة المنتجات بالجملة',
    'التجارة الإلكترونية',
    'إدارة المتاجر والسلاسل التجارية',
    'تصنيع المنتجات الغذائية',
    'تصنيع الملابس والمنسوجات',
    'تصنيع الأثاث',
    'الصناعات الكيميائية',
    'المقاولات والتطوير العقاري',
    'إدارة وتأجير العقارات',
    'المطاعم والوجبات السريعة',
    'الكافيهات والمشروبات',
    'الفنادق والإقامة',
    'السياحة وتنظيم الرحلات',
    'الشحن والتوصيل',
    'النقل والتخزين',
    'الخدمات الطبية والعيادات',
    'الصيدليات',
    'المعامل والتحاليل الطبية',
    'التعليم المدرسي',
    'التدريب والكورسات',
    'الخدمات المحاسبية',
    'الخدمات القانونية',
    'الاستشارات الإدارية',
    'تطوير البرمجيات والتطبيقات',
    'خدمات التسويق الرقمي',
    'إدارة وسائل التواصل الاجتماعي',
    'الإنتاج الإعلامي والتصميم',
    'الاستيراد والتصدير',
    'الزراعة والمحاصيل',
    'تربية المواشي والدواجن',
  ];
  @override
  void initState() {
    final user = context.read<AuthCubit>().signupParams!;
    industrieController = TextEditingController(text: user.industry);
    businessDomainController = TextEditingController(text: user.businessDomain);
    jobTitleController = TextEditingController(text: user.jobTitle);
    companyNameController = TextEditingController(text: user.companyName);

    formKey = GlobalKey<FormState>();

    super.initState();
  }

  @override
  void dispose() {
    industrieController.dispose();
    businessDomainController.dispose();
    companyNameController.dispose();
    jobTitleController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),

      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constrains) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constrains.maxHeight),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: BlocConsumer<AuthCubit, AuthState>(
                      listenWhen: (previous, current) => current is AuthFailure,
                      listener: (context, state) {
                        appSnackBar(
                          context,
                          (state as AuthFailure).message,
                          state: SnakeBarState.error,
                        );
                      },
                      builder: (context, state) {
                        return Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Form(
                              key: formKey,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Gap(8),
                                  const SignupPageIndicator(stage: 3),
                                  const Gap(24),
                                  IconButton(
                                    onPressed: state.isBusy
                                        ? null
                                        : () {
                                            context.pop(context);
                                          },
                                    icon: SvgPicture.asset(
                                      Assets.iconsArrowBack,
                                      height: 28,
                                    ),
                                  ),
                                  const Gap(12),
                                  const Text(
                                    "خلّينا نتعرف عليك أكتر.",
                                    style: AppTextStyle.bold28,
                                  ),
                                  const Gap(6),
                                  const Text(
                                    "معلومات بسيطة تساعدنا نقدم لك تحليلات تناسب طبيعة عملك.",
                                    style: AppTextStyle.regular16,
                                  ),
                                  const Gap(30),
                                  Text(
                                    "مجال العمل",
                                    style: AppTextStyle.semiBold20.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const Gap(4),
                                  AppDropDownMenu(
                                    enabled: !state.isBusy,
                                    items: industries,
                                    hintText: "مجال العمل (Industry)",
                                    controller: industrieController,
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
                                    enabled: !state.isBusy,

                                    items: businessDomains,
                                    hintText:
                                        "النشاط التجاري (Business Domain)",
                                    controller: businessDomainController,
                                    validator:
                                        AppValidator.businessDomainValidator(),
                                  ),
                                  const Gap(6),
                                  Text(
                                    "المسمي الوظيفي",
                                    style: AppTextStyle.semiBold20.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const Gap(4),
                                  AppTextFormField(
                                    enabled: !state.isBusy,

                                    label: "المسمي الوظيفي",
                                    controller: jobTitleController,
                                    keyboardType: TextInputType.text,
                                    textInputAction: TextInputAction.next,
                                    validator: AppValidator.jobTitleValidator(),
                                  ),
                                  const Gap(6),
                                  Text(
                                    "الشركة",
                                    style: AppTextStyle.semiBold20.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  const Gap(4),
                                  AppTextFormField(
                                    enabled: !state.isBusy,

                                    label: "اسم الشركة",
                                    controller: companyNameController,
                                    keyboardType: TextInputType.text,
                                    textInputAction: TextInputAction.done,
                                    validator:
                                        AppValidator.companyNameValidator(),
                                  ),
                                  const Gap(56),
                                ],
                              ),
                            ),
                            Column(
                              children: [
                                AppButtons(
                                  isLoading: state.isLoading(AuthAction.signup),
                                  child: const Text(
                                    "التالي",
                                    style: AppTextStyle.semiBold18,
                                  ),
                                  onPressed: () async {
                                    if (formKey.currentState!.validate()) {
                                      context
                                          .read<AuthCubit>()
                                          .signupParams = context
                                          .read<AuthCubit>()
                                          .signupParams!
                                          .copyWith(
                                            jobTitle: jobTitleController.text,
                                            companyName:
                                                companyNameController.text,
                                            businessDomain:
                                                businessDomainController.text,
                                            industry: industrieController.text,
                                          );

                                      final isSuccess = await context
                                          .read<AuthCubit>()
                                          .signup();

                                      if (isSuccess && context.mounted) {
                                        context.go(AppRoutes.login);
                                      }
                                    }
                                  },
                                ),
                                const Gap(100),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
