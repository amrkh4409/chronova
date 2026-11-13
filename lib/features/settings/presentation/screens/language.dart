import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/features/settings/presentation/cubit/language_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:chronova/core/services/admob/admob_service.dart';
import 'package:chronova/core/widgets/banner_ad_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageScreen extends StatelessWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        String currentLang = "en";

        if (state is LanguageChanged) {
          currentLang = state.languageCode;
        }

        return Scaffold(
          appBar: CustomSettingsAppBar(title: S.of(context).language),
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  splashColor: Theme.of(
                    context,
                  ).colorScheme.primary.withValues(alpha: 0.05),
                  highlightColor: Colors.transparent,
                  child: Ink(
                    padding: EdgeInsets.symmetric(vertical: 20, horizontal: 15),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(10),
                    ),
        
                    child: Row(
                      children: [
                        Text(
                          S.of(context).language,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
        
                        const Spacer(),
        
                        // زر اللغة الحالية
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Theme.of(
                              context,
                            ).colorScheme.primary.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            currentLang == "ar" ? "العربية" : "English",
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  onTap: () {
                    _openLangSheet(context);
                  },
                ),
              ),
              const Spacer(),
              const BannerAdWidget(),
              const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  void _openLangSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => BlocProvider.value(
        value: context.read<LanguageCubit>(),
        child: _LangSheet(),
      ),
    );
  }
}

class _LangSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LanguageCubit, LanguageState>(
      builder: (context, state) {
        String currentLang = "en";

        if (state is LanguageChanged) {
          currentLang = state.languageCode;
        }
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            // mainAxisSize: MainAxisSize,
            children: [
              Container(
                height: 5,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.grey.shade500.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 20),
              Text(S.of(context).select_language, style: Theme.of(context).textTheme.titleLarge),

              const SizedBox(height: 20),

              Row(
                children: [
                  Expanded(
                    child: _langOption(
                      context,
                      "العربية",
                      "ar",
                      currentLang == "ar",
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _langOption(
                      context,
                      "English",
                      "en",
                      currentLang == "en",
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _langOption(
    BuildContext context,
    String title,
    String code,
    bool isSelected,
  ) {
    return GestureDetector(
      onTap: () async {
        final isPremium = await AdMobService.isPremiumUser();
        if (!isPremium) {
            await AdMobService.showRewardedAd(
                onUserEarnedReward: (reward) {
                    // Reward earned
                },
                onAdDismissed: () {
                     // Proceed regardless of completion? 
                     // Or check if watched?
                     // Following previous pattern, assuming strictly show ad.
                }
            );
        }
        
        if (context.mounted) {
            context.read<LanguageCubit>().changeLanguage(code);
            Navigator.of(context).pop();
        }
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        height: 100,
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.1)
              : Theme.of(
                  context,
                ).scaffoldBackgroundColor.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (isSelected)
              Icon(Icons.check, color: Theme.of(context).colorScheme.primary),
            SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: isSelected
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).textTheme.bodyLarge?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
