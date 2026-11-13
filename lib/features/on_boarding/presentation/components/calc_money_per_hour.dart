import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/features/on_boarding/presentation/cubits/on_boarding_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:chronova/features/on_boarding/presentation/components/custom_text_field.dart';

class CalcMoneyPerHour extends StatefulWidget {
  const CalcMoneyPerHour({super.key});

  @override
  State<CalcMoneyPerHour> createState() => _CalcMoneyPerHourState();
}

class _CalcMoneyPerHourState extends State<CalcMoneyPerHour> {
  final TextEditingController totalController = TextEditingController();
  final TextEditingController dailyController = TextEditingController();
  final TextEditingController hourlyController = TextEditingController();

  void calculateSalary() {
    final state = context.read<OnBoardingCubit>().state;
    if (totalController.text.isEmpty) return;

    final total = double.tryParse(totalController.text) ?? 0.0;

    int totalDays = state.period == "weekly" ? 7 : 30;
    int workDays = totalDays - state.holidays!;

    double daily = total / workDays;
    double hourly = daily / state.workHours!; // نفترض 10 ساعات عمل يوميًا


    dailyController.text = daily.toStringAsFixed(2);
    hourlyController.text = hourly.toStringAsFixed(2);

    
    context.read<OnBoardingCubit>().updateData(OnBoardingData(
      salary: total,
      mainSalaryPerHour: hourly
    ));
  }

  @override
  void dispose() {
    totalController.dispose();
    dailyController.dispose();
    hourlyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.read<OnBoardingCubit>().state;

    return Column(
      children: [
        // اختيار الفترة (أسبوع أو شهر)
        CustomTextField(
          controller: totalController,
          hintText: state.period == "weekly"
              ? "${S.of(context).wage} ${S.of(context).the_week}"
              : "${S.of(context).wage} ${S.of(context).the_month}",
          keyboardType: TextInputType.number,
          onChanged: (_) => calculateSalary(),
        ),
        const SizedBox(height: 10),
        // الأجر اليومي والساعة
        Opacity(
          opacity: 0.7,
          child: Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: dailyController,
                  hintText: "${S.of(context).wage} ${S.of(context).the_day}",
                  readOnly: true,
                ),
              ),
              const SizedBox(width: 10),
              Icon(
                SolarIconsOutline.repeatOneMinimalistic,
                color: Theme.of(context).colorScheme.primary,
                size: 24,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: CustomTextField(
                  controller: hourlyController,
                  hintText: "${S.of(context).wage} ${S.of(context).the_hour}",
                  readOnly: true,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
