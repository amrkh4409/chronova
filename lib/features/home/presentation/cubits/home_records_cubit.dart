import 'package:bloc/bloc.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/features/home/data/record_data_source.dart';
import 'package:chronova/features/home/domain/model/record_card_data.dart';
import 'package:chronova/features/on_boarding/domain/models/on_boarding_data.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'home_records_state.dart';

class HomeRecordsCubit extends Cubit<HomeRecordsState> {
  final RecordDataSource _recordDataSource;

  HomeRecordsCubit(this._recordDataSource) : super(HomeRecordsInitial());

  Future<void> fetchRecords() async {
    emit(HomeRecordsLoading());

    final OnBoardingData? settings = await LocalStorageService.getOnBoardingData();
    final period = settings?.period ?? "weekly";

    try {
      final records = period == "monthly"
          ? await _recordDataSource.getCurrentMonthRecords()
          : await _recordDataSource.getCurrentWeekRecords();

      print("✅ Records fetched: ${records.length}");
      final formattedRecords = records
          .map((record) => RecordCardData(record: record, ))
          .toList();
      if (records.isEmpty) {
        emit(HomeRecordsEmpty("لا يوجد سجلات"));
      } else {
        emit(HomeRecordsLoaded(records: formattedRecords, period: period));
      }
    } catch (e) {
      emit(HomeRecordsError(e.toString()));
    }
  }
}
