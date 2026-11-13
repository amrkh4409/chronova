import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/on_boarding/presentation/components/glow_painter.dart';
import 'package:chronova/features/settings/presentation/cubit/language_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class OnBoardingWelcomeScreen extends StatefulWidget {
  final VoidCallback onNext;
  const OnBoardingWelcomeScreen({
    super.key,
    required this.onNext,
  });

  @override
  State<OnBoardingWelcomeScreen> createState() =>
      _OnBoardingWelcomeScreenState();
}

class _OnBoardingWelcomeScreenState extends State<OnBoardingWelcomeScreen>
    with SingleTickerProviderStateMixin {
  String currentLang = LanguageService.languageCode;

  Future<void> _changeLanguage() async {
    final newLang = currentLang == 'ar' ? 'en' : 'ar';
    context.read<LanguageCubit>().changeLanguage(newLang);
    setState(() => currentLang = newLang);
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
          child: CustomPaint(
            painter: GlowPainter(),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 50),
                  // The Logo
                  Center(
                    child: SvgPicture.asset(
                      "assets/logo/logo.svg",
                      semanticsLabel: 'logo',
                      width: 50,
                    ),
                  ),

                  // Stack Images
                  SizedBox(
                    height: 250,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Positioned(
                          left: -42,
                          top: 52,
                          child: Image.asset(
                            "assets/images/hand_with_money.png",
                            width: 217,
                          ),
                        ),
                        Positioned(
                          right: -37,
                          top: 24,
                          child: Transform.scale(
                            scaleX: -1,
                            child: Image.asset(
                              "assets/images/hand_with_stopwatch.png",
                              width: 191,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 90),
                  // Texts
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).onboarding_welcomeTitle,
                          style: Theme.of(context).textTheme.headlineLarge,
                        ),
                        SizedBox(height: 20),
                        Text(
                          S.of(context).onboarding_welcomeSubtitle,
                          textAlign: TextAlign.start,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        SizedBox(height: 20),
                        Text(
                          S.of(context).onboarding_welcomeText,
                          textAlign: TextAlign.start,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        SizedBox(height: 30),

                        // Next Button
                        Row(
                          children: [
                            ElevatedButton(
                              onPressed: widget.onNext,
                              style: Theme.of(context).elevatedButtonTheme.style
                                  ?.copyWith(
                                    textStyle: WidgetStateProperty.all(
                                      TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        fontFamily: "Cairo",
                                      ),
                                    ),
                                    backgroundColor: WidgetStateProperty.all(
                                      AppColors.primary,
                                    ),
                                    foregroundColor: WidgetStateProperty.all(
                                      Colors.white,
                                    ),
                                    padding: WidgetStateProperty.all(
                                      EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 15,
                                      ),
                                    ),
                                  ),
                              child: Text(
                                S.of(context).onboarding_welcomeButton,
                              ),
                            ),
                            SizedBox(width: 10),
                            ElevatedButton(
                              onPressed: _changeLanguage,
                              style: Theme.of(context).elevatedButtonTheme.style
                                  ?.copyWith(
                                    backgroundColor: WidgetStateProperty.all(
                                      Theme.of(context).colorScheme.onPrimary,
                                    ),
                                    padding: WidgetStateProperty.all(
                                      EdgeInsets.symmetric(
                                        horizontal: 20,
                                        vertical: 15,
                                      ),
                                    ),
                                  ),
                              child: Text(
                                currentLang == 'ar' ? 'English' : 'العربية',
                                style: Theme.of(context).textTheme.labelMedium
                                    ?.copyWith(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                      fontSize: 14
                                    ),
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