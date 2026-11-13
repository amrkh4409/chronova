import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/services/language/language_service.dart';
import 'package:chronova/core/services/notifications/local_notifications_service.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/history/domain/model/work_summary.dart';
import 'package:chronova/features/history/presentation/components/history_rich_text.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:solar_icons/solar_icons.dart';

class HistoryCard extends StatefulWidget {
  const HistoryCard({
    super.key,
    required this.date,
    required this.summaryContent,
    this.currency,
    this.onDetails,
    this.onExport,
    this.onDelete,
  });

  final DateTime date;

  final WorkSummary summaryContent;

  final String? currency;
  final VoidCallback? onDetails;
  final VoidCallback? onExport;
  final VoidCallback? onDelete;

  @override
  State<HistoryCard> createState() => _HistoryCardState();
}

class _HistoryCardState extends State<HistoryCard> {
  String getMonthName(DateTime date) {
    final monthName = DateFormat.MMMM(
      LanguageService.languageCode,
    ).format(date);

    return monthName;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: CustomPaint(
        painter: HistoryCardPaint(),
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      widget.onDetails!();
                    },
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: widget.summaryContent.weekNumber == null
                                ? "${widget.date.year}\n"
                                : "${getMonthName(widget.date)} ${widget.date.year}\n",
                            style: Theme.of(context).textTheme.bodyLarge
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                  height: 1.1,
                                ),
                          ),
                          TextSpan(
                            text: widget.summaryContent.weekNumber == null
                                ? getMonthName(widget.date)
                                : "${S.of(context).week} - ${widget.summaryContent.weekNumber == 0 ? 1 : widget.summaryContent.weekNumber}",
                            // text: "${widget.date.day}\n",
                            style: Theme.of(
                              context,
                            ).textTheme.titleLarge?.copyWith(height: 1.4),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      PopupMenuButton(
                        offset: const Offset(0, 10),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        menuPadding: EdgeInsets.zero,
                        clipBehavior: Clip.hardEdge,
                        enableFeedback: true,
                        popUpAnimationStyle: AnimationStyle(
                          curve: Curves.easeInCirc,
                          duration: const Duration(milliseconds: 300),
                          reverseCurve: Curves.easeInCirc,
                        ),
                        shadowColor: Colors.black.withValues(alpha: 0.4),
                        color: Theme.of(context).colorScheme.surface,
                        position: PopupMenuPosition.under,
                        onOpened: () {
                          HapticFeedback.selectionClick();
                        },

                        onSelected: (value) {
                          if (value == 'delete') {
                            HapticFeedback.mediumImpact();
                            widget.onDelete!();
                            // 🗑️ تنفيذ أمر الحذف
                          } else if (value == 'export') {
                            HapticFeedback.mediumImpact();
                            widget.onExport!();
                        
                          } else if (value == 'details') {
                            HapticFeedback.mediumImpact();
                            widget.onDetails!();
                          }
                        },
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'delete',
                            child: Row(
                              children: [
                                Icon(
                                  SolarIconsOutline.trashBinMinimalistic,
                                  color: Theme.of(context).colorScheme.error,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  S.of(context).deleteRecord,
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.color
                                            ?.withValues(alpha: 0.7),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'export',
                            child: Row(
                              children: [
                                Icon(
                                  SolarIconsOutline.fileDownload,

                                  color: Theme.of(
                                    context,
                                  ).colorScheme.secondary,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  S.of(context).exportPdf,
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.color
                                            ?.withValues(alpha: 0.7),
                                      ),
                                ),
                              ],
                            ),
                          ),
                          PopupMenuItem(
                            value: 'details',
                            child: Row(
                              children: [
                                Icon(
                                  SolarIconsOutline.infoCircle,
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                                SizedBox(width: 10),
                                Text(
                                  S.of(context).viewDetails,
                                  style: Theme.of(context).textTheme.labelMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .textTheme
                                            .labelMedium
                                            ?.color
                                            ?.withValues(alpha: 0.7),
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        child: Container(
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.onPrimary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(
                            SolarIconsOutline.menuDots,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HistoryRichText(
                        text: widget.summaryContent.attendedDays.toString(),
                        span: S.of(context).days,
                        label: S.of(context).attendanceDays,
                      ),
                      SizedBox(height: 10),

                      HistoryRichText(
                        text: widget.summaryContent.absentDays.toString(),
                        span: S.of(context).days,
                        label: S.of(context).absentDays,
                        spanColor: Theme.of(context).colorScheme.error,
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      HistoryRichText(
                        text: formatDecimalHours(
                          widget.summaryContent.totalHours,
                        ),
                        span: S.of(context).hour,
                        label: S.of(context).totalHours,
                      ),
                      SizedBox(height: 10),

                      HistoryRichText(
                        text: widget.summaryContent.totalSalary.toStringAsFixed(
                          2,
                        ),
                        span: widget.currency ?? "EGP",
                        label: S.of(context).totalSalary,
                        spanColor: Theme.of(context).colorScheme.secondary,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class HistoryCardPaint extends CustomPainter {
  final Color color;

  HistoryCardPaint({this.color = AppColors.primary});

  @override
  void paint(Canvas canvas, Size size) {
    // ارسم الشكل البيضاوي (الظل)
    final ovalPaint = Paint()
      ..color = color.withValues(alpha: 0.1)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40);

    final ovalRect = Rect.fromCenter(
      center: Offset(size.width / 2, 0),
      width: size.width * 0.7,
      height: 50,
    );
    // final ovalRect2 = Rect.fromCenter(
    //   center: Offset(size.width / 2, size.height),
    //   width: size.width * 0.7,
    //   height: 50,
    // );

    canvas.drawOval(ovalRect, ovalPaint);

    // canvas.drawOval(ovalRect2, ovalPaint);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
