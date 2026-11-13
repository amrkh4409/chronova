import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/on_boarding/domain/models/custom_dropdown_item.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/features/on_boarding/presentation/components/custom_dorpdown_menu.dart';
import 'package:chronova/features/on_boarding/presentation/cubits/on_boarding_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class OnBoardingTimeScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const OnBoardingTimeScreen({
    super.key,
    required this.onNext,
    required this.onPrevious,
  });

  @override
  State<OnBoardingTimeScreen> createState() => _OnBoardingTimeScreenState();
}

class _OnBoardingTimeScreenState extends State<OnBoardingTimeScreen> {
  List<int> workHours = List.generate(12, (index) => index + 1);

  int? selectedWorkHour;
  String? selectedPeriod;
  String? selectedWeekStart;

  bool disabledWeekBeginningDay = true;

  List<CustomDropdownItem> workHoursOptions = [];
  List<CustomDropdownItem> howCalcHistoryOptions = [];
  List<CustomDropdownItem> weekBeginningDayOptions = [];

  @override
  void initState() {
    super.initState();
  }

  void _onNextPressed() {
    final cubit = context.read<OnBoardingCubit>();

    final bool isWeekly = selectedPeriod == "weekly";

    if (selectedWorkHour == null ||
        selectedPeriod == null ||
        (disabledWeekBeginningDay == false && selectedWeekStart == null)) {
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

    cubit.updateData(
      OnBoardingData(
        workHours: selectedWorkHour,
        period: selectedPeriod,
        weekBeginningDayOptions: isWeekly ? selectedWeekStart : null,
      ),
    );

    widget.onNext();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Builder(
                  builder: (context) {
                     workHoursOptions = workHours
                        .map(
                          (e) => CustomDropdownItem(label: "$e ${S.of(context).hours}", value: e),
                        )
                        .toList();

                    howCalcHistoryOptions = [
                      CustomDropdownItem(
                        label: S.of(context).onboarding_step1_dropdown_howCalcHistory_option1,
                        value: "weekly",
                      ),
                      CustomDropdownItem(
                        label: S.of(context).onboarding_step1_dropdown_howCalcHistory_option2,
                        value: "monthly",
                      ),
                    ];

                    weekBeginningDayOptions = [
                      CustomDropdownItem(label: S.of(context).saturday, value: "saturday"),
                      CustomDropdownItem(label: S.of(context).sunday, value: "sunday"),
                      CustomDropdownItem(label: S.of(context).monday, value: "monday"),
                      CustomDropdownItem(label: S.of(context).tuesday, value: "tuesday"),
                      CustomDropdownItem(label: S.of(context).wednesday, value: "wednesday"),
                      CustomDropdownItem(label: S.of(context).thursday, value: "thursday"),
                      CustomDropdownItem(label: S.of(context).friday, value: "friday"),
                    ];
                    return SizedBox();
                  }
                ),
                const SizedBox(height: 50),
                // Logo
                Center(
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        "assets/logo/logo.svg",
                        semanticsLabel: 'logo',
                        width: 50,
                      ),
                      const SizedBox(height: 30),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.secondary.withValues(alpha: 0.2),
                              blurRadius: 100,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Image.asset(
                          "assets/images/OnBoarding_1.png",
                          width: 207,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 43),
                // Title & Subtitle
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        S.of(context).onboarding_step1_title,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 15),
                      Text(
                        S.of(context).onboarding_step1_subtitle,
                        textAlign: TextAlign.center,
                        style: Theme.of(
                          context,
                        ).textTheme.bodySmall?.copyWith(height: 1.8),
                      ),
                      const SizedBox(height: 40),

                      // Dropdowns
                      CustomDropdownMenu(
                        hint: S
                            .of(context)
                            .onboarding_step1_dropdown_workhours_hint,
                        items: workHoursOptions,
                        onSelected: (value) {
                          setState(() {
                            selectedWorkHour = value;
                          });
                        },
                      ),
                      const SizedBox(height: 15),
                      CustomDropdownMenu(
                        hint: S
                            .of(context)
                            .onboarding_step1_dropdown_howCalcHistory_hint,
                        items: howCalcHistoryOptions,
                        onSelected: (value) {
                          setState(() {
                            selectedPeriod = value;
                            value != "weekly"
                                ? disabledWeekBeginningDay = true
                                : disabledWeekBeginningDay = false;
                          });
                        },
                      ),
                      const SizedBox(height: 15),
                      CustomDropdownMenu(
                        hint: S
                            .of(context)
                            .onboarding_step1_dropdown_weekBeginningDayOptions_hint,
                        items: weekBeginningDayOptions,
                        disabled: disabledWeekBeginningDay,
                        onSelected: (value) {
                          setState(() {
                            selectedWeekStart = value;
                          });
                        },
                      ),
                      const SizedBox(height: 25),

                      // Button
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
                          const SizedBox(width: 10),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: _onNextPressed,
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                  vertical: 15,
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
    );
  }
}
