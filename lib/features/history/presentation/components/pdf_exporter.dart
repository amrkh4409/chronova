import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/services/v1/local_storage_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/home/domain/model/record_card_data.dart';
import 'package:chronova/features/history/domain/model/work_summary.dart';

// ✅ تعريف متغيرات عامة جديدة لتخزين بيانات الأصول
late ByteData cairoFontData;
late ByteData cairoBoldData;
late String logoSvg;

/// يستدعى مرة واحدة مثلاً داخل main() أو أول ما يفتح التطبيق
/// يستدعى مرة واحدة مثلاً داخل main() أو عند بدء تشغيل التطبيق
Future<void> initPdfAssets() async {
  cairoFontData = await rootBundle.load('assets/fonts/Cairo-Regular.ttf');
  cairoBoldData = await rootBundle.load('assets/fonts/Cairo-Bold.ttf');
  logoSvg = await rootBundle.loadString('assets/logo/logo.svg');
  debugPrint('✅ تم تحميل أصول PDF بنجاح');
}

// ✅ الوظيفة الأساسية لتصدير ومشاركة الـ PDF
Future<void> exportWorkSummaryPdf({
  required BuildContext context,
  required WorkSummary workSummary,
  required DateTime dateKey,
  required bool showMoreDetails,
}) async {
  // مؤشر تحميل أثناء إنشاء الملف
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => const Center(child: CircularProgressIndicator(color: AppColors.secondary,)),
  );

  try {
    // 1. تمرير البيانات المحملة مسبقاً إلى دالة _generatePdfBytes
    final pdfBytes = await compute(_generatePdfBytes, {
      'workSummary': workSummary,
      'dateKey': dateKey,
      'showMoreDetails': showMoreDetails,
      'lang': LanguageService.languageCode,
      'settings': await LocalStorageService.getOnBoardingData(),
      'cairoFontData': cairoFontData, // تمرير بيانات الخط العادي
      'cairoBoldData': cairoBoldData, // تمرير بيانات الخط العريض
      'logoSvg': logoSvg, // تمرير السلسلة النصية للـ SVG
    });

    // 2. عملية المشاركة (وهي عملية UI) تبقى على الـ Isolate الرئيسي
    await Printing.sharePdf(
      bytes: pdfBytes,
      filename: _generateFileName(workSummary, dateKey),
    ).timeout(const Duration(seconds: 15));
  } catch (e) {
    debugPrint('❌ خطأ في تصدير PDF: $e');
  } finally {
    Navigator.pop(context); // إغلاق مؤشر التحميل
  }
}

// ✅ توليد اسم الملف
String _generateFileName(WorkSummary summary, DateTime dateKey) {
  final lang = LanguageService.languageCode;
  final isArabic = lang.startsWith('ar');
  final month = DateFormat.MMMM(isArabic ? 'ar' : 'en').format(dateKey);

  return isArabic
      ? (summary.weekNumber != null
            ? 'تقرير_العمل_الأسبوع_${summary.weekNumber}_$month${dateKey.year}.pdf'
            : 'تقرير_العمل_عن_شهر_$month${dateKey.year}.pdf')
      : (summary.weekNumber != null
            ? 'WorkReport_Week${summary.weekNumber}_$month${dateKey.year}.pdf'
            : 'WorkReport_$month${dateKey.year}.pdf');
}

// ✅ الدالة اللي تشتغل في isolate لتوليد PDF
Future<Uint8List> _generatePdfBytes(Map<String, dynamic> data) async {
  // WidgetsFlutterBinding.ensureInitialized(); // لم تعد ضرورية
  final WorkSummary workSummary = data['workSummary'];
  final DateTime dateKey = data['dateKey'];
  final bool showMoreDetails = data['showMoreDetails'];
  final String lang = data['lang'];
  final settings = data['settings'];
  
  await initializeDateFormatting(lang, null);
  // ✅ استقبال البيانات المحملة مسبقاً
  final ByteData cairoFontData = data['cairoFontData'];
  final ByteData cairoBoldData = data['cairoBoldData'];
  final String logoSvg = data['logoSvg'];

  final isArabic = lang.startsWith('ar');
  final textDirection = isArabic ? pw.TextDirection.rtl : pw.TextDirection.ltr;

  // ✅ إنشاء الخطوط مباشرة من البيانات المستلمة
  final cairoFont = pw.Font.ttf(cairoFontData);
  final cairoBold = pw.Font.ttf(cairoBoldData);
  
  final pdf = pw.Document();

  pdf.addPage(
    pw.MultiPage(
      pageTheme: pw.PageTheme(
        textDirection: textDirection,
        margin: const pw.EdgeInsets.all(30),
        theme: pw.ThemeData.withFont(base: cairoFont, bold: cairoBold),
      ),
      build: (context) => [
        pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  workSummary.weekNumber != null
                      ? (isArabic ? '${showMoreDetails ? "تقرير" : "ملخص"} الأسبوع' : 'Weekly ${showMoreDetails ? "Report" : "Summary"}')
                      : (isArabic ? '${showMoreDetails ? "تقرير" : "ملخص"} الشهر' : 'Monthly ${showMoreDetails ? "Report" : "Summary"}'),
                  style: pw.TextStyle(
                    fontSize: 20,
                    fontWeight: pw.FontWeight.bold,
                    color: toPdfColor(AppColors.primary),
                  ),
                ),
                pw.Text(
                  DateFormat.yMMMM(lang).format(dateKey),
                  style: pw.TextStyle(fontSize: 14, color: PdfColors.grey600),
                ),
              ],
            ),
            pw.SvgImage(svg: logoSvg, height: 50), // استخدام الـ SVG المُمرر
          ],
        ),
        pw.SizedBox(height: 20),

        ...buildWorkSummaryTable(
          workSummary,
          lang: lang,
          showMoreDetails: showMoreDetails,
          currency: settings?.currency ?? 'EGP',
        ),

        pw.SizedBox(height: 20),
        pw.Center(
          child: pw.Text(
            isArabic
                ? "تم الانشاء بواسطة تطبيق كرونوفا"
                : "Created by Chronova App",
            style: pw.TextStyle(fontSize: 16, color: PdfColors.grey600),
          ),
        ),
      ],
    ),
  );

  return pdf.save();
}

  // TODO: add more options like add check in and check out times and hidden the total money in the report
// ✅ تحويل اللون لـ PdfColor
PdfColor toPdfColor(Color color) => PdfColor.fromInt(color.value);

// ✅ بناء الجدول
List<pw.Widget> buildWorkSummaryTable(
  WorkSummary workSummary, {
  required String lang,
  String currency = 'EGP',
  bool showMoreDetails = false,
}) {
  final isArabic = lang.startsWith('ar');
  final headers = isArabic
      ? ['اليوم', 'التاريخ', 'الساعات', 'الحالة']
      : ['Day', 'Date', 'Hours', 'Status'];

  final sortedRows = workSummary.records
    ..sort((a, b) => a.date.compareTo(b.date));

  final rows = sortedRows.map((record) {
    PdfColor bgColor;

    if (record.state == RecordState.leave) {
      bgColor = toPdfColor(AppColors.subOrange);
    } else if (record.state == RecordState.absent) {
      bgColor = toPdfColor(AppColors.subRed);
    } else if (record.state == RecordState.attendance ||
        record.state == RecordState.holidayAttendance) {
      bgColor = toPdfColor(AppColors.subPrimary);
    } else {
      bgColor = PdfColors.white;
    }

    final dayName = DateFormat.EEEE(lang).format(record.date);
    final date = record.date.toString().split(' ')[0];
    final hours = (record.attendanceHours + record.extraHours);
    final status = record.state == RecordState.attendance
        ? (isArabic ? 'حضور' : 'Attendance')
        : record.state == RecordState.absent
        ? (isArabic ? 'غياب' : 'Absence')
        : record.state == RecordState.holidayAttendance
        ? (isArabic ? 'حضور في يوم إجازة' : 'Holiday Attendance')
        : (isArabic ? 'إجازة' : 'Leave');

    final cells = [
      pw.Container(
        alignment: pw.Alignment.center,
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(dayName),
      ),
      pw.Container(
        alignment: pw.Alignment.center,
        padding: const pw.EdgeInsets.all(6),
        child: pw.Text(date),
      ),
      pw.Container(
        alignment: pw.Alignment.center,
        padding: const pw.EdgeInsets.all(6),
        decoration: pw.BoxDecoration(
          color: record.extraHours > 1
              ? toPdfColor(AppColors.subSecondary)
              : null,
        ),
        child: pw.Text(formatDecimalHours(hours)),
      ),
      pw.Container(
        alignment: pw.Alignment.center,
        padding: const pw.EdgeInsets.all(6),
        decoration: pw.BoxDecoration(color: bgColor),
        child: pw.Text(status),
      ),
    ];

    return pw.TableRow(children: isArabic ? cells.reversed.toList() : cells);
  }).toList();

  final headerCells = headers
      .map(
        (h) => pw.Container(
          alignment: pw.Alignment.center,
          height: 30,
          child: pw.Text(
            h,
            style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
          ),
        ),
      )
      .toList();

  return [
    if (showMoreDetails) ...[
      pw.Table(
        border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.8),
        children: [
          pw.TableRow(
            decoration: pw.BoxDecoration(color: PdfColors.blue100),
            children: isArabic ? headerCells.reversed.toList() : headerCells,
          ),
          ...rows,
        ],
      ),
      pw.SizedBox(height: 20),
    ],
    pw.Table(
      border: pw.TableBorder.all(color: PdfColors.grey300, width: 0.8),
      children: [
        _summaryRow(
          isArabic ? "عدد أيام الحضور" : "Attended Days",
          workSummary.attendedDays.toString(),
          toPdfColor(AppColors.subPrimary),
          isArabic,
        ),
        _summaryRow(
          isArabic ? "عدد أيام الغياب" : "Absent Days",
          workSummary.absentDays.toString(),
          toPdfColor(AppColors.subRed),
          isArabic,
        ),
        _summaryRow(
          isArabic ? "مجموع الساعات" : "Total Hours",
          formatDecimalHours(workSummary.totalHours),
          toPdfColor(AppColors.subPrimary),
          isArabic,
        ),
        _summaryRow(
          isArabic ? "الراتب" : "Salary",
          "${workSummary.totalSalary.toStringAsFixed(2)} $currency",
          toPdfColor(AppColors.subSecondary),
          isArabic,
        ),
      ],
    ),
  ];
}

pw.TableRow _summaryRow(
  String title,
  String value,
  PdfColor bgColor,
  bool isArabic,
) {
  final cells = [
    pw.Container(
      alignment: pw.Alignment.center,
      decoration: pw.BoxDecoration(color: bgColor),
      height: 30,
      child: pw.Text(
        title,
        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
      ),
    ),
    pw.Container(
      alignment: pw.Alignment.center,
      height: 30,
      child: pw.Text(value),
    ),
  ];
  return pw.TableRow(children: isArabic ? cells.reversed.toList() : cells);
}
