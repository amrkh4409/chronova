import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/on_boarding/domain/models/custom_dropdown_item.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/features/on_boarding/presentation/components/calc_money_per_hour.dart';
import 'package:chronova/features/on_boarding/presentation/components/custom_dorpdown_menu.dart';
import 'package:chronova/features/on_boarding/presentation/cubits/on_boarding_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class OnBoardingExtraTimeScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const OnBoardingExtraTimeScreen({
    super.key,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  State<OnBoardingExtraTimeScreen> createState() =>
      _OnBoardingExtraTimeScreenState();
}

class _OnBoardingExtraTimeScreenState extends State<OnBoardingExtraTimeScreen> {
  TextEditingController controller = TextEditingController();

  List<CustomDropdownItem> currencies = [];
  double? selectedOvertimeRate;
  String? selectedCurrency;

  void _onNextPressed() {
    final cubit = context.read<OnBoardingCubit>();
    final state = cubit.state;

    // ✅ Validation
    if (state.mainSalaryPerHour == null ||
        state.mainSalaryPerHour == 0 ||
        selectedOvertimeRate == null ||
        selectedCurrency == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            S.of(context).please_fill_all_fields,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
          backgroundColor: Theme.of(context).colorScheme.onError,
        ),
      );
      return;
    }

    // ✅ Save Data
    cubit.updateData(
      OnBoardingData(
        extraTimeSalaryPerHour: selectedOvertimeRate,
        currency: selectedCurrency,
      ),
    );

    widget.onNext();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        body: SafeArea(
          child: GestureDetector(
            onTap: () {
              FocusScope.of(context).unfocus();
            },
            child: SingleChildScrollView(
              child: Column(
              children: [
                Builder(
                  builder: (context) {
                    final lang = Localizations.localeOf(context).languageCode;
                    currencies = [
                      CustomDropdownItem(
                        label: lang == 'ar' ? "(EGP) الجنيه المصري" : "(EGP) Egyptian Pound",
                        value: "EGP",
                      ),
                      CustomDropdownItem(
                        label: lang == 'ar' ? "(USD) دولار أمريكي" : "(USD) US Dollar",
                        value: "USD",
                      ),
                      CustomDropdownItem(
                        label: lang == 'ar' ? "(EUR) اليورو" : "(EUR) Euro",
                        value: "EUR",
                      ),
                      CustomDropdownItem(
                        label: lang == 'ar' ? "(SAR) ريال سعودي" : "(SAR) Saudi Riyal",
                        value: "SAR",
                      ),
                    ];
                    return SizedBox();
                  }
                ),
                  SizedBox(height: 50),
                  // The Logo
                  Center(
                    child: Column(
                      children: [
                        SvgPicture.asset(
                          "assets/logo/logo.svg",
                          semanticsLabel: 'logo',
                          width: 50,
                        ),
                        SizedBox(height: 60),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100),

                            boxShadow: [
                              BoxShadow(
                                color: AppColors.secondary.withValues(
                                  alpha: 0.3,
                                ),
                                blurRadius: 100,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Image.asset(
                            "assets/images/calc.png",
                            width: 146,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 43),
                  // Content
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          children: [
                            Text(
                              S.of(context).onboarding_step3_title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            SizedBox(height: 15),
                            Text(
                              S.of(context).onboarding_step3_subtitle,
                              textAlign: TextAlign.center,
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(height: 1.8),
                            ),
                          ],
                        ),
                        // text fields
                        SizedBox(height: 30),
                        CalcMoneyPerHour(),
                        SizedBox(height: 10),
                        // the extra time cost picker
                        CustomDropdownMenu(
                          hint: S
                              .of(context)
                              .onboarding_step3_dropdown_overtimeRate_hint,
                          items: [
                            CustomDropdownItem(label: "1x", value: 1),
                            CustomDropdownItem(label: "1.5x", value: 1.5),
                            CustomDropdownItem(label: "2x", value: 2),
                            CustomDropdownItem(label: "3x", value: 3),
                            CustomDropdownItem(label: "4x", value: 4),
                          ],
                          onSelected: (value) {
                            setState(() {
                              selectedOvertimeRate = (value as num).toDouble();
                            });
                          },
                        ),
                        SizedBox(height: 10),

                        // the currency picker
                        CustomDropdownMenu(
                          hint: S.of(context).onboarding_step3_select_currency,
                          items: currencies,
                          onSelected: (value) {
                            setState(() {
                              selectedCurrency = value;
                            });
                          },
                        ),
                        SizedBox(height: 30),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: widget.onPrevious,
                                style: ElevatedButton.styleFrom().copyWith(
                                  backgroundColor: WidgetStateProperty.all(
                                    Theme.of(context).colorScheme.onSecondary,
                                  ),
                                  foregroundColor: WidgetStateProperty.all(
                                    Theme.of(context).colorScheme.secondary,
                                  ),
                                  padding: WidgetStateProperty.all(
                                    const EdgeInsets.symmetric(vertical: 15),
                                  ),
                                ),
                                child: Text(S.of(context).previous),
                              ),
                            ),
                            SizedBox(width: 10),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _onNextPressed,
                                style: ElevatedButton.styleFrom().copyWith(
                                  backgroundColor: WidgetStateProperty.all(
                                    Theme.of(context).colorScheme.primary,
                                  ),
                                  foregroundColor: WidgetStateProperty.all(
                                    Colors.white,
                                  ),
                                  padding: WidgetStateProperty.all(
                                    const EdgeInsets.symmetric(vertical: 15),
                                  ),
                                ),
                                child: Text(S.of(context).next),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
