// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:chronova/core/domain/model/record_model.dart';
import 'package:flutter/material.dart';

import 'package:chronova/features/home/domain/model/record_card_data.dart';
import 'package:chronova/features/home/presentation/components/statistics_card.dart';
import 'package:chronova/features/home/presentation/components/statistics_card_content.dart';
import 'package:chronova/generated/l10n.dart';

class StatisticsCardsSection extends StatelessWidget {
  final List<RecordCardData> recordCardData;
  final String currency;
  const StatisticsCardsSection({super.key, required this.recordCardData, required this.currency});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            children: [
              StatisticsCard(
                backgroundColor: Theme.of(context).colorScheme.onPrimary,
                items: [
                  StatisticsCardContent(
                    data: recordCardData
                        .map((e) => e.attendanceHours)
                        .reduce((a, b) => a + b),
                    label: S.of(context).home_statistics_time_card_label1,

                    hours: true,
                  ),
                  StatisticsCardContent(
                    data: recordCardData
                        .map((e) => e.extraHours)
                        .reduce((a, b) => a + b),
                    label: S.of(context).home_statistics_time_card_label2,
                    hours: true,
                  ),
                  StatisticsCardContent(
                    data: recordCardData
                        .map((e) => e.totalHours)
                        .reduce((a, b) => a + b),

                    label: S.of(context).home_statistics_time_card_label3,
                    hours: true,
                  ),
                ],
              ),
            ],
          ),
        ),
        SizedBox(width: 15),
        Expanded(
          child: Column(
            children: [
              StatisticsCard(
                height: 127,
                padding: const EdgeInsets.all(20),
                backgroundColor: Theme.of(context).colorScheme.onSecondary,
                items: [
                  StatisticsCardContent(
                    data: recordCardData
                        .map((e) => e.totalSalary)
                        .reduce((a, b) => a + b),

                    label: S.of(context).home_statistics_salary_card_label,
                    money: true,
                  ),
                ],
              ),
              SizedBox(height: 15),
              StatisticsCard(
                height: 127,
                padding: const EdgeInsets.all(20),
                boarder: true,
                items: [
                  StatisticsCardContent(
                    data: recordCardData.map((e) {
                      if (e.stateEnum == RecordState.attendance) {
                        return 1;
                      }
                      return 0;
                    }).reduce((a, b) => a + b),

                    label: S.of(context).home_statistics_days_card_label,
                    days: true,
                    enableAnimation: false,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
