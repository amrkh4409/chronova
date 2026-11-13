import 'package:chronova/core/services/notifications/local_notifications_service.dart';
import 'package:chronova/features/settings/data/notifications_pref.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'notifications_settings_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  NotificationsCubit() : super(NotificationsInitial());

  /// Load initial state from SharedPref
  Future<void> load() async {
    final enabled = await NotificationPref.isEnabled();

    if (enabled) {
      emit(NotificationsEnabled());
    } else {
      emit(NotificationsDisabled());
    }
  }

  /// Toggle notifications ON/OFF
  Future<void> toggle(bool value) async {
    if (value) {
      await NotificationPref.setEnabled(true);
      emit(NotificationsEnabled());
    } else {
      await NotificationPref.setEnabled(false);

      // Cancel all scheduled notifications
      await LocalNotificationsService.cancelAllNotifications();

      emit(NotificationsDisabled());
    }
  }

  /// Helper
  bool get isEnabled => state is NotificationsEnabled;
}
