import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/on_boarding/domain/models/custom_dropdown_item.dart';
import 'package:chronova/features/on_boarding/presentation/components/custom_dropdown_menu_multi_select.dart';
import 'package:chronova/features/on_boarding/presentation/cubits/on_boarding_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class OnBoardingHolidayScreen extends StatefulWidget {
  final VoidCallback onNext;
  final VoidCallback onPrevious;

  const OnBoardingHolidayScreen({super.key, required this.onNext, required this.onPrevious});

  @override
  State<OnBoardingHolidayScreen> createState() =>
      _OnBoardingHolidayScreenState();
}

class _OnBoardingHolidayScreenState extends State<OnBoardingHolidayScreen> {
  List<CustomDropdownItem> selectedHolidays = [];

  List<CustomDropdownItem> holidayData = [];

  void _onNextPressed() {
    // if (selectedHolidays.isEmpty) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     SnackBar(
    //       content: Text(
    //         S.of(context).please_fill_all_fields,
    //         style: Theme.of(context).textTheme.labelLarge?.copyWith(
    //           color: Theme.of(context).colorScheme.error,
    //         ),
    //       ),
    //       backgroundColor: Theme.of(context).colorScheme.onError,
    //     ),
    //   );
    //   return;
    // }

    // ✅ Save to Cubit
    context.read<OnBoardingCubit>().saveHolidays(
      selectedHolidays.map((e) => e.value as String).toList(),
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
                    holidayData = [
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
                Center(
                  child: Column(
                    children: [
                      SvgPicture.asset(
                        "assets/logo/logo.svg",
                        semanticsLabel: 'logo',
                        width: 50,
                      ),
                      const SizedBox(height: 70),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(100),
                          boxShadow: [
                            BoxShadow(
                              color: AppColors.secondary.withValues(alpha: 0.3),
                              blurRadius: 100,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.only(left: 70),
                          child: Image.asset(
                            "assets/images/calendar.png",
                            width: 164,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 43),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Column(
                        children: [
                          Text(
                            S.of(context).onboarding_step2_title,
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(height: 15),
                          Text(
                            S.of(context).onboarding_step2_subtitle,
                            textAlign: TextAlign.center,
                            style: Theme.of(
                              context,
                            ).textTheme.bodySmall?.copyWith(height: 1.8),
                          ),
                        ],
                      ),
                      const SizedBox(height: 40),
                      CustomDropdownMenuMultiSelect(
                        options: holidayData,
                        placeholder: S
                            .of(context)
                            .onboarding_step2_dropdown_holiday_hint,
                        onChanged: (value) {
                          setState(() {
                            selectedHolidays = value;
                          });
                        },
                      ),
                      const SizedBox(height: 30),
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
    );
  }
}
