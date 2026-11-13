import 'package:chronova/core/data/repositories/v1/record_repository.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/themes/components/animated_list_children.dart';
import 'package:chronova/core/widgets/banner_ad_widget.dart';
import 'package:chronova/features/home/presentation/components/custom_app_bar.dart';
import 'package:chronova/features/home/presentation/components/record_card.dart';
import 'package:chronova/features/home/presentation/components/statistics_cards_section.dart';
import 'package:chronova/features/home/presentation/cubits/home_records_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:chronova/features/home/data/record_data_source.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeRecordsCubit _recordsCubit;

  String _currency = "EGP";



  Future<void> _loadCurrency() async {
    final settings = await LocalStorageService.getOnBoardingData();
    final currency = settings?.currency;
    setState(() {
      _currency = currency ?? "EGP";
    });
  }

  @override
  void initState() {
    super.initState();
    _recordsCubit = HomeRecordsCubit(RecordDataSource(RecordRepository()));
    _recordsCubit.fetchRecords();
    _loadCurrency();
  }

  @override
  void dispose() {
    _recordsCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider.value(
        value: _recordsCubit,
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: const SystemUiOverlayStyle(
            systemNavigationBarColor: Colors.transparent,
            statusBarColor: Colors.transparent,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: BlocBuilder<HomeRecordsCubit, HomeRecordsState>(
              builder: (context, state) {
                if (state is HomeRecordsLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is HomeRecordsError) {
                  return Center(child: Text('❌ ${state.message}'));
                } else if (state is HomeRecordsEmpty) {
                  return Column(
                    children: [
                      Expanded(
                        child: Center(
                          child: Text(
                            state.message,
                            // S.of(context).home_records_empty,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ),
                      ),
                      const BannerAdWidget(),
                    ],
                  );
                } else if (state is HomeRecordsLoaded) {
                  print(state.records[0].record.toMap().toString());
                  return SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // 🔹 العنوان
                        Text(
                          state.period == "monthly"
                              ? S
                                    .of(context)
                                    .home_statistics_title(
                                      S.of(context).the_month,
                                    )
                              : S
                                    .of(context)
                                    .home_statistics_title(
                                      S.of(context).the_week,
                                    ),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 20),

                        // 🔹 الكروت الإحصائية
                        StatisticsCardsSection(recordCardData: state.records , currency: _currency,),
                        const SizedBox(height: 20),

                        // 🔹 العنوان الثاني
                        Text(
                          state.period == "monthly"
                              ? S
                                    .of(context)
                                    .home_records_title(S.of(context).the_month)
                              : S
                                    .of(context)
                                    .home_records_title(S.of(context).the_week),
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 20),

                        // 🔹 القائمة المتحركة بالسجلات
                        AnimatedListChildren(
                          children: state.records
                              .map((record) => RecordCard(record: record,))
                              .toList(),
                        ),
                        const SizedBox(height: 15),
                        const BannerAdWidget(),
                      ],
                    ),
                  );
                }

                return const SizedBox(); // الحالة المبدئية
              },
            ),
          ),
        ),
      ),
    );
  }
}
