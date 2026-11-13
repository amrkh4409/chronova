import 'package:chronova/features/settings/presentation/components/custom_settings_appbar.dart';
import 'package:chronova/core/widgets/banner_ad_widget.dart';
import 'package:chronova/features/settings/presentation/components/custom_switch_tile.dart';
import 'package:chronova/features/settings/presentation/cubit/notifications_settings_cubit.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NotificationsCubit, NotificationsState>(
      builder: (context, state) {
        final enabled = state is NotificationsEnabled;
        return Scaffold(
          appBar: CustomSettingsAppBar(title: S.of(context).notifications),
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: ListView(
              children: [
                CustomSwitchTile(
                  value: enabled,
                  onChanged: (value) =>
                      context.read<NotificationsCubit>().toggle(value),
                  title: S.of(context).notifications_toggle,
                  subtitle: S.of(context).notifications_toggle_description,
                ),
                const SizedBox(height: 20),
                const BannerAdWidget(),
              ],
            ),
          ),
        );
      },
    );
  }
}
