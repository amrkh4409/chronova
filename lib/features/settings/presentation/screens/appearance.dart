import 'package:chronova/features/home/presentation/components/custom_app_bar.dart';
import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppearanceScreen extends StatefulWidget {
  const AppearanceScreen({super.key});

  @override
  State<AppearanceScreen> createState() => _AppearanceScreenState();
}

class _AppearanceScreenState extends State<AppearanceScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomSettingsAppBar(title: S.of(context).appearance),
      body: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                S.of(context).theme_mode,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              RadioListTile<ThemeMode>(
                title: Text(S.of(context).light_mode),
                subtitle: Text(S.of(context).light_mode_description),
                value: ThemeMode.light,
                groupValue: state.themeMode,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    context.read<ThemeCubit>().changeTheme(value);
                  }
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(height: 8),
              RadioListTile<ThemeMode>(
                title: Text(S.of(context).dark_mode),
                subtitle: Text(S.of(context).dark_mode_description),
                value: ThemeMode.dark,
                groupValue: state.themeMode,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    context.read<ThemeCubit>().changeTheme(value);
                  }
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              const SizedBox(height: 8),
              RadioListTile<ThemeMode>(
                title: Text(S.of(context).system_mode),
                subtitle: Text(S.of(context).system_mode_description),
                value: ThemeMode.system,
                groupValue: state.themeMode,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    context.read<ThemeCubit>().changeTheme(value);
                  }
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}