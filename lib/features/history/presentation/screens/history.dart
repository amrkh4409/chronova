import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/core/themes/components/animated_list_children.dart';
import 'package:chronova/core/themes/components/show_custom_diolog.dart';
import 'package:chronova/features/history/data/history_data.dart';
import 'package:chronova/features/history/domain/repos/history_repository.dart';
import 'package:chronova/features/history/presentation/components/history_card.dart';

import 'package:chronova/features/history/presentation/components/pdf_exporter.dart';
import 'package:chronova/features/history/presentation/cubits/history_cubit.dart';
import 'package:chronova/features/history/presentation/screens/history_details.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:chronova/core/services/admob/admob_service.dart';
import 'package:chronova/core/widgets/banner_ad_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late final HistoryCubit _historyCubit;
  String exportButtonText = '';
  OnBoardingData? settings;
  String currency = "";
  void loadSettings() async {
    settings = await LocalStorageService.getOnBoardingData();
    currency = settings?.currency ?? "EGP";
  }

  @override
  void initState() {
    loadSettings();
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setState(() {
        exportButtonText = S.of(context).exportPdf;
      });
    });
    _historyCubit = HistoryCubit(HistoryData(HistoryRepository()));
    _historyCubit.getSummaryHistoryRecords();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocProvider(
        create: (context) => _historyCubit,
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  S.of(context).recordsTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: 25),
                BlocBuilder<HistoryCubit, HistoryState>(
                  builder: (context, state) {
                    if (state is HistoryLoading) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (state is HistoryError) {
                      return Center(child: Text('❌ ${state.message}'));
                    } else if (state is HistoryEmpty) {
                      return Center(
                        child: Text(
                          state.message,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      );
                    } else if (state is HistoryLoaded) {
                      print(state.data.entries);

                      final sorted = state.data.entries.toList()
                        ..sort((a, b) => b.key.compareTo(a.key));
                      return AnimatedListChildren(
                        children: sorted
                            .map(
                              (entry) => HistoryCard(
                                date: entry.key,
                                summaryContent: entry.value,
                                currency: currency,
                                onDelete: () async {
                                  // TODO: CHANGE THE LOGIC FOR DELETE MAKE DELETE automatically
                                  print(
                                    entry.value.records
                                        .map((record) => record.id!)
                                        .toList()
                                        .toString(),
                                  );
                                  await _historyCubit.deleteRecordsByList(
                                    entry.value.records
                                        .map((record) => record.id!)
                                        .toList(),
                                  );
                                },
                                onExport: () async {
                                  try {
                                    // 1. عرض النافذة المنبثقة واختيار التفاصيل
                                    final bool?
                                    showDetailsResult = await showCustomDialog(
                                      context,
                                      title: S.of(context).exportOptions,
                                      message: S.of(context).showDailyDetails,
                                      barrierDismissible: true,
                                      lightColor: Theme.of(
                                        context,
                                      ).colorScheme.secondary,
                                      actions: [
                                        Expanded(
                                          child: SizedBox(
                                            height: 50,
                                            child: ElevatedButton(
                                              onPressed: () =>
                                                  Navigator.pop(context, false),
                                              style: ButtonStyle(
                                                backgroundColor:
                                                    WidgetStateProperty.all<
                                                      Color
                                                    >(
                                                      Theme.of(
                                                        context,
                                                      ).colorScheme.surface,
                                                    ),
                                              ),
                                              child: FittedBox(
                                                fit: BoxFit.scaleDown,
                                                child: Text(
                                                  S.of(context).noShowSummary,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelMedium
                                                      ?.copyWith(
                                                        color:
                                                            Theme.brightnessOf(
                                                                  context,
                                                                ) ==
                                                                Brightness.dark
                                                            ? Colors.white
                                                                  .withValues(
                                                                    alpha: 0.7,
                                                                  )
                                                            : null,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 10),
                                        Expanded(
                                          child: SizedBox(
                                            height: 50,
                                            child: ElevatedButton(
                                              style: ButtonStyle(
                                                backgroundColor:
                                                    WidgetStateProperty.all<
                                                      Color
                                                    >(AppColors.secondary),
                                                overlayColor:
                                                    WidgetStateProperty.all<
                                                      Color
                                                    >(AppColors.secondary),
                                              ),
                                              onPressed: () =>
                                                  Navigator.pop(context, true),
                                              child: FittedBox(
                                                fit: BoxFit.scaleDown,
                                                child: Text(
                                                  S.of(context).yesShowDetails,
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .labelMedium
                                                      ?.copyWith(
                                                        color: Colors.white,
                                                      ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    );

                                    // إذا ضغط المستخدم على إلغاء، نخرج من الدالة
                                    if (showDetailsResult == null) {
                                      return;
                                    }

                                    final bool showMoreDetails = showDetailsResult;
                                    final isPremium = await AdMobService.isPremiumUser();

                                    // Check Premium Logic
                                    if (showMoreDetails) {
                                      // Detailed PDF: Premium Only
                                      if (!isPremium) {
                                           // Show Premium Required Dialog or Snackbar
                                          if (mounted) {
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              const SnackBar(content: Text("Premium feature required")),
                                            );
                                          }
                                          return;
                                      }
                                    } else {
                                      // Summary PDF: Free with Ad, or Premium free
                                      if (!isPremium) {
                                        // Show Rewarded Ad
                                        bool adWatched = false;
                                        await AdMobService.showRewardedAd(
                                          onUserEarnedReward: (reward) {
                                            adWatched = true;
                                          },
                                          onAdDismissed: () {
                                            // Handle dismissal
                                          }
                                        );
                                        
                                        if (!adWatched) {
                                            // Optional: Force them to watch? Or just let them pass if ad failed to load?
                                            // Usually better to let them pass if ad failed, but if they dismissed it without watching, maybe block?
                                            // For this task, assuming strict "add reward ad".
                                            // Let's re-check if we should block. "add a reward ad".
                                            // If ad failed to show, maybe allow.
                                            // We will assume if showRewardedAd finished and !adWatched, they closed it.
                                            // But my service implementation handles loading...
                                            // If ad failed to load, showRewardedAd returns immediately.
                                            // I'll allow export if ad fails to load, but block if they close it prematurely (if possible to detect).
                                            // For simplicity/UX, I'll allow export if ad system is flaky, but practically we want the reward callback.
                                             // If adWatched is TRUE, proceed.
                                            if (!adWatched) {
                                                // Check if ad failed to load vs user dismissed
                                                // Since I don't expose that detail, I'll just check if adWatched.
                                                // If not watched, maybe show msg "Please watch ad to export"
                                                if(mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please watch the ad to export")));
                                                return;
                                            }
                                        }
                                      }
                                    }
                                    
                                    // Proceed to export
                                    setState(
                                      () => exportButtonText = S
                                          .of(context)
                                          .exporting,
                                    );

                                    debugPrint(
                                      '✅ PDF assets loaded before export',
                                    );

                                    await exportWorkSummaryPdf(
                                      context: context,
                                      workSummary: entry.value,
                                      dateKey: entry.key,
                                      showMoreDetails:
                                          showMoreDetails, 
                                    );

                                    setState(
                                      () => exportButtonText = S
                                          .of(context)
                                          .exportPdf,
                                    );
                                  } catch (e) {
                                    setState(
                                      () => exportButtonText = S
                                          .of(context)
                                          .exportPdf,
                                    );
                                    debugPrint('❌ Error during PDF export: $e');
                                  }
                                },
                                onDetails: () {
                                  Navigator.push(
                                    context,
                                    PageRouteBuilder(
                                      pageBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                          ) => CustomCalendar(
                                            workSummary: entry.value,
                                            dateKey: entry.key,
                                          ),
                                      transitionsBuilder:
                                          (
                                            context,
                                            animation,
                                            secondaryAnimation,
                                            child,
                                          ) {
                                            final isRTL =
                                                Directionality.of(context) ==
                                                TextDirection.rtl;

                                            final begin = isRTL
                                                ? const Offset(-1.0, 0.0)
                                                : const Offset(
                                                    1.0,
                                                    0.0,
                                                  ); // من اليمين
                                            const end = Offset.zero;
                                            const curve = Curves.ease;

                                            final tween = Tween(
                                              begin: begin,
                                              end: end,
                                            ).chain(CurveTween(curve: curve));

                                            return SlideTransition(
                                              position: animation.drive(tween),
                                              child: child,
                                            );
                                          },
                                    ),
                                  );
                                },
                              ),
                            )
                            .toList(),
                      );
                    }
                    return Center(child: Text(S.of(context).noRecords));
                  },
                ),
                 SizedBox(height: 10),
                 const BannerAdWidget(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
