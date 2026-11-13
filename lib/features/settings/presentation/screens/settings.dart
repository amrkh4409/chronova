import 'package:chronova/features/settings/presentation/cubit/notifications_settings_cubit.dart';
import 'package:chronova/features/settings/presentation/screens/about_app.dart';
import 'package:chronova/features/settings/presentation/screens/appearance.dart';
import 'package:chronova/features/settings/presentation/screens/edit_time_and_salary.dart';
import 'package:chronova/features/settings/presentation/screens/language.dart';
import 'package:chronova/features/settings/presentation/screens/notification.dart';
import 'package:chronova/features/settings/presentation/screens/profile.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solar_icons/solar_icons.dart';
import 'package:chronova/core/widgets/banner_ad_widget.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(S.of(context).settings, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 25),
            SettingsLink(
              title: S.of(context).profile,
              decoration: S.of(context).profile_description,
              icon: Icon(
                SolarIconsOutline.user,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const ProfileScreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final isRTL =
                              Directionality.of(context) == TextDirection.rtl;

                          final begin = isRTL
                              ? const Offset(-1.0, 0.0)
                              : const Offset(1.0, 0.0);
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
            const SizedBox(height: 15),
            SettingsLink(
              title: S.of(context).time_and_salary,
              decoration: S.of(context).time_and_salary_description,
              icon: Icon(
                SolarIconsOutline.handMoney,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const EditTimeAndSalaryScreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final isRTL =
                              Directionality.of(context) == TextDirection.rtl;

                          final begin = isRTL
                              ? const Offset(-1.0, 0.0)
                              : const Offset(1.0, 0.0);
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
            const SizedBox(height: 15),
            SettingsLink(
              title: S.of(context).notifications,
              decoration: S.of(context).notifications_description,
              icon: Icon(
                SolarIconsOutline.bell,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        BlocProvider(
                          create: (context) => NotificationsCubit()..load(),
                          child: const NotificationScreen(),
                        ),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final isRTL =
                              Directionality.of(context) == TextDirection.rtl;

                          final begin = isRTL
                              ? const Offset(-1.0, 0.0)
                              : const Offset(1.0, 0.0);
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
            const SizedBox(height: 15),
            SettingsLink(
              title: S.of(context).language,
              decoration: S.of(context).language_description,
              icon: Icon(
                SolarIconsOutline.globus,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const LanguageScreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final isRTL =
                              Directionality.of(context) == TextDirection.rtl;

                          final begin = isRTL
                              ? const Offset(-1.0, 0.0)
                              : const Offset(1.0, 0.0);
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
            const SizedBox(height: 15),
            SettingsLink(
              title: S.of(context).appearance,
              decoration: S.of(context).appearance_description,
              icon: Icon(
                SolarIconsOutline.palette,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const AppearanceScreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final isRTL =
                              Directionality.of(context) == TextDirection.rtl;

                          final begin = isRTL
                              ? const Offset(-1.0, 0.0)
                              : const Offset(1.0, 0.0);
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
            const SizedBox(height: 15),
            SettingsLink(
              title: S.of(context).data_management,
              decoration: S.of(context).data_management_description,
              icon: Icon(
                SolarIconsOutline.serverSquareCloud,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {},
            ),
            const SizedBox(height: 15),
            SettingsLink(
              title: S.of(context).about_app,
              decoration: S.of(context).about_app_description,
              icon: Icon(
                SolarIconsOutline.infoSquare,
                size: 24,
                color: Theme.of(context).colorScheme.primary,
              ),
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        const AboutAppScreen(),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
                          final isRTL =
                              Directionality.of(context) == TextDirection.rtl;

                          final begin = isRTL
                              ? const Offset(-1.0, 0.0)
                              : const Offset(1.0, 0.0);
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
             SizedBox(height: 20),
             const BannerAdWidget(),
          ],
        ),
      ),
    );
  }
}

class SettingsLink extends StatelessWidget {
  final String title;
  final String decoration;
  final VoidCallback onTap;
  final Icon icon;
  const SettingsLink({
    required this.icon,
    super.key,
    required this.title,
    required this.decoration,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      splashColor: Theme.of(
        context,
      ).colorScheme.primary.withValues(alpha: 0.05),
      highlightColor: Colors.transparent,
      onTap: onTap,
      child: Ink(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Theme.of(
                  context,
                ).colorScheme.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: icon,
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(
                    context,
                  ).textTheme.titleMedium?.copyWith(fontSize: 15),
                ),
                Text(
                  decoration,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontSize: 13),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
