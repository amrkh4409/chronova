import 'package:chronova/core/domain/model/record_model.dart';
import 'package:chronova/core/functions/functions.dart';
import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/home/domain/model/record_card_data.dart';
import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:chronova/core/services/admob/admob_service.dart';

class RecordCard extends StatefulWidget {
  final RecordCardData record;


  const RecordCard({super.key, required this.record});

  @override
  State<RecordCard> createState() => _RecordCardState();
}

class _RecordCardState extends State<RecordCard> {

//  String _currency = "EGP";



//   Future<void> _loadCurrency() async {
//     final settings = await LocalStorageService.getOnBoardingData();
//     final currency = settings?.currency;
//     setState(() {
//       _currency = currency ?? "EGP";
//     });
//   }

//   @override
//   void initState() {
//     super.initState();
//     _loadCurrency();
//   }







  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:  () async {
        await AdMobService.showInterstitialAd(
          onAdDismissed: () {
             if (context.mounted) {
               widget.record.showRecordDetails(context);
             }
          }
        );
      },
      child: Container(
        height: 120,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(width: 1, color: Colors.transparent),
        ),
        child: CustomPaint(
          painter: RecordCardPaint(color: widget.record.stateColor),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RichText(
                      softWrap: true,
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: widget.record.dayName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                          TextSpan(
                            text: "  ${widget.record.date}",
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ],
                      ),
                    ),

                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          widget.record.stateLabel,
                          style: Theme.of(context).textTheme.labelSmall
                              ?.copyWith(color: widget.record.stateColor),
                        ),
                        SizedBox(width: 7),
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            color: widget.record.stateColor,

                            borderRadius: BorderRadius.circular(6),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                Opacity(
                  opacity:
                      widget.record.stateEnum == RecordState.attendance ||
                          widget.record.stateEnum ==
                              RecordState.holidayAttendance
                      ? 1
                      : 0.6,
                  child: Flex(
                    direction: Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: widget.record.checkInTimeParts["time"],
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                TextSpan(
                                  text:
                                      ".${widget.record.checkInTimeParts["period"]}",
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            S.of(context).the_check_in,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: widget.record.checkOutTimeParts["time"],
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                TextSpan(
                                  text:
                                      ".${widget.record.checkOutTimeParts["period"]}",
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            S.of(context).the_check_out,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: formatDecimalHours(
                                    widget.record.totalHours,
                                  ),
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),
                                TextSpan(
                                  text: "/${S.of(context).hour}",
                                  style: Theme.of(context).textTheme.labelSmall
                                      ?.copyWith(
                                        color: Theme.of(
                                          context,
                                        ).colorScheme.primary,
                                      ),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            S.of(context).the_total,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RecordCardPaint extends CustomPainter {
  final Color color;

  RecordCardPaint({this.color = AppColors.primary});

  @override
  void paint(Canvas canvas, Size size) {
    // ارسم الشكل البيضاوي (الظل)
    final ovalPaint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20);

    final ovalRect = Rect.fromCenter(
      center: Offset(size.width / 2, 0),
      width: size.width * 0.7,
      height: 5,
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
