// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bloc/bloc.dart';
import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:meta/meta.dart';

import 'package:chronova/features/history/data/history_data.dart';
import 'package:chronova/features/history/domain/repos/history_repository.dart';
import 'package:chronova/features/history/domain/model/work_summary.dart';

part 'history_state.dart';

class HistoryCubit extends Cubit<HistoryState> {
  HistoryCubit(this.db) : super(HistoryInitial());
  final HistoryData db;
  final lang = LanguageService.languageCode;
  Future<void> refreshHistory() async => getSummaryHistoryRecords();

  Future<void> getSummaryHistoryRecords() async {
    emit(HistoryLoading());
    final settings = await LocalStorageService.getOnBoardingData();
    final period = settings?.period ?? "weekly";
    try {
      final historyRecords = period == "monthly"
          ? await db.getAllMonthsRecords()
          : await db.getAllWeeksRecords();

      if (historyRecords.isEmpty) return emit(HistoryEmpty(lang == "ar" ? "لا يوجد سجلات" : "No records"));
      emit(HistoryLoaded(historyRecords));
    } catch (e) {
      emit(HistoryError(lang == "ar" ? "حدث خطأ ما" : "An error occurred"));
    }
  }

  Future<void> deleteRecordsByList(List<int> ids) async {
    try {
      await db.deleteRecordsByList(ids);
      await refreshHistory();
    } catch (e) {
      print("❌ Error deleting records: $e");
    }
  }
      
}
