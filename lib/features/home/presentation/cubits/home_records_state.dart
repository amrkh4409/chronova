part of 'home_records_cubit.dart';

@immutable
sealed class HomeRecordsState {}

/// 🔹 الحالة الابتدائية
final class HomeRecordsInitial extends HomeRecordsState {}

/// 🔹 حالة التحميل (أثناء جلب البيانات)
final class HomeRecordsLoading extends HomeRecordsState {}

/// 🔹 حالة النجاح (تم تحميل السجلات)
final class HomeRecordsLoaded extends HomeRecordsState {
  final List<RecordCardData> records; // السجلات (الأسبوع أو الشهر)
  final String period;
  HomeRecordsLoaded({required this.records, required this.period});
}

/// 🔹 حالة عدم وجود بيانات
final class HomeRecordsEmpty extends HomeRecordsState {
  final String message;
  HomeRecordsEmpty(this.message);
}

/// 🔹 حالة الخطأ
final class HomeRecordsError extends HomeRecordsState {
  final String message;
  HomeRecordsError(this.message);
}
