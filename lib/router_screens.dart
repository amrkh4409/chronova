import 'package:chronova/features/history/presentation/screens/history.dart';
import 'package:chronova/features/home/presentation/components/custom_app_bar.dart';
import 'package:chronova/features/home/presentation/screens/home.dart';
import 'package:chronova/features/settings/presentation/screens/settings.dart';
import 'package:chronova/features/timer/presentation/cubits/timer_cubit.dart';
import 'package:chronova/features/timer/presentation/screens/timer.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:solar_icons/solar_icons.dart';

class RouterScreens extends StatefulWidget {
  const RouterScreens({super.key});

  @override
  State<RouterScreens> createState() => _RouterScreensState();
}

class _RouterScreensState extends State<RouterScreens> {
  int _currentIndex = 0;
  late final TimerCubit _timerCubit;
  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    // Create TimerCubit once and reuse it to prevent state loss on rebuild
    _timerCubit = TimerCubit()..loadTimer();
    
    _pages = [
      const HomeScreen(),
      BlocProvider.value(
        value: _timerCubit,
        child: const TimerScreen(),
      ),
      const HistoryScreen(),
      const Settings(),
    ];
  }

  @override
  void dispose() {
    _timerCubit.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        systemNavigationBarColor: Colors.transparent,
        statusBarColor: Colors.transparent,
      ),
      child: Scaffold(
        appBar: CustomAppBar(),

        body: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),

          child: _pages[_currentIndex],
        ),
        bottomNavigationBar: NavigationBar(
          height: 80,
          elevation: 2,
          overlayColor: WidgetStateProperty.all<Color>(
            Theme.of(context).colorScheme.primary.withValues(alpha: 0.2),
          ),
          
          selectedIndex: _currentIndex,
          onDestinationSelected: (index) {
            setState(() => _currentIndex = index);
          },
          indicatorColor: Theme.of(context).colorScheme.onPrimary,
          backgroundColor: Theme.of(context).colorScheme.surface,
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,

          destinations: [
            NavigationDestination(
              icon: Icon(SolarIconsOutline.home2, size: 22),
              selectedIcon: Icon(SolarIconsBold.home2, size: 23),
              label: S.of(context).bottom_navigation_home,
            ),
            NavigationDestination(
              icon: Icon(SolarIconsOutline.stopwatch, size: 22),
              selectedIcon: Icon(SolarIconsBold.stopwatch, size: 23),
              label: S.of(context).bottom_navigation_timer,
            ),
            NavigationDestination(
              icon: Icon(SolarIconsOutline.calendarMark, size: 22),
              selectedIcon: Icon(SolarIconsBold.calendarMark, size: 22),
              label: S.of(context).bottom_navigation_history,
            ),
            NavigationDestination(
              icon: Icon(SolarIconsOutline.settingsMinimalistic, size: 22),
              selectedIcon: Icon(SolarIconsBold.settingsMinimalistic, size: 22),
              label: S.of(context).bottom_navigation_settings,
            ),
            // لو عايز تضيف إعدادات بعدين
            // NavigationDestination(
            //   icon: Icon(Icons.settings_outlined),
            //   selectedIcon: Icon(Icons.settings),
            //   label: 'الإعدادات',
            // ),
          ],
        ),
      ),
    );
  }
}
