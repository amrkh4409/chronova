import 'package:chronova/features/authentication/presentation/screens/sign_in_screen.dart';
import 'package:chronova/features/home/presentation/screens/home.dart';
import 'package:chronova/features/on_boarding/presentation/components/get_started_painter.dart';
import 'package:chronova/features/on_boarding/presentation/cubits/on_boarding_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:chronova/router_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class OnBoardingGetStartedScreen extends StatefulWidget {
  const OnBoardingGetStartedScreen({super.key});

  @override
  State<OnBoardingGetStartedScreen> createState() =>
      _OnBoardingGetStartedScreenState();
}

class _OnBoardingGetStartedScreenState
    extends State<OnBoardingGetStartedScreen> {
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
            painter: GetStartedPainter(),
            child: SingleChildScrollView(
              child: Column(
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
                  SizedBox(height: 60),

                  // Stack Images
                  SizedBox(
                    height: 300,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        Positioned(
                          left: -18,
                          top: 0,
                          child: Image.asset(
                            "assets/images/currency.png",
                            width: MediaQuery.of(context).size.width * 0.58,
                          ),
                        ),
                        Positioned(
                          right: -18,
                          bottom: -20,
                          child: Image.asset(
                            "assets/images/cloud.png",

                            width: MediaQuery.of(context).size.width * 0.68,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Content
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(
                          children: [
                            Text(
                              S.of(context).onboarding_step4_title,
                              textAlign: TextAlign.center,
                              style: Theme.of(context).textTheme.headlineSmall,
                            ),
                            SizedBox(height: 15),
                            Text(
                              S.of(context).onboarding_step4_subtitle,
                              textAlign: TextAlign.center,
                              style: Theme.of(
                                context,
                              ).textTheme.bodySmall?.copyWith(height: 1.8),
                            ),
                          ],
                        ),
                        SizedBox(height: 40),

                        ElevatedButton(
                          onPressed: () async {
                            await context.read<OnBoardingCubit>().saveAllData();
                            Navigator.pushReplacement(
                              mounted ? context : context,
                              MaterialPageRoute(
                                builder: (context) => const RouterScreens(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom().copyWith(
                            backgroundColor: WidgetStateProperty.all(
                              Theme.of(context).colorScheme.primary,
                            ),
                            foregroundColor: WidgetStateProperty.all(
                              Colors.white,
                            ),
                            textStyle: WidgetStateProperty.all(
                              Theme.of(context).textTheme.labelLarge,
                            ),
                            padding: WidgetStateProperty.all(
                              const EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                          child: Text(S.of(context).get_started),
                        ),
                        SizedBox(height: 15),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.pushReplacement(
                              mounted ? context : context,
                              MaterialPageRoute(
                                builder: (context) => const SignInScreen(),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom().copyWith(
                            backgroundColor: WidgetStateProperty.all(
                              Theme.of(context).colorScheme.secondary,
                            ),
                            textStyle: WidgetStateProperty.all(
                              Theme.of(context).textTheme.labelLarge,
                            ),
                            foregroundColor: WidgetStateProperty.all(
                              Colors.white,
                            ),
                            padding: WidgetStateProperty.all(
                              const EdgeInsets.symmetric(vertical: 15),
                            ),
                          ),
                          child: Text(
                            S.of(context).onboarding_step4_register_button,
                          ),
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
