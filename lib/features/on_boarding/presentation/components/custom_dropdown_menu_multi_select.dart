import 'package:chronova/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:chronova/features/on_boarding/domain/models/custom_dropdown_item.dart';

class CustomDropdownMenuMultiSelect extends StatefulWidget {
  /// النص اللي يظهر في الأول (لما ما يكونش فيه اختيار)
  final String placeholder;

  /// عنوان البوتوم شيت
  final String? title;

  /// قائمة الخيارات
  final List<CustomDropdownItem> options;

  /// Callback بيرجع القيم المختارة (اختياري)
  final ValueChanged<List<CustomDropdownItem>>? onChanged;

  /// القيم المختارة مسبقاً
  final List<CustomDropdownItem>? initialSelectedValues;

  const CustomDropdownMenuMultiSelect({
    super.key,
    this.title,
    required this.placeholder,
    required this.options,
    this.onChanged,
    this.initialSelectedValues,
  });

  @override
  State<CustomDropdownMenuMultiSelect> createState() =>
      _CustomDropdownMenuMultiSelectState();
}

class _CustomDropdownMenuMultiSelectState
    extends State<CustomDropdownMenuMultiSelect> {
  List<CustomDropdownItem> selectedItems = [];

  @override
  void initState() {
    super.initState();
    if (widget.initialSelectedValues != null) {
      selectedItems = List<CustomDropdownItem>.from(widget.initialSelectedValues!);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      borderRadius: BorderRadius.circular(10),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: _showMultiSelectBottomSheet, // هنفتح البوتوم شيت هنا
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          width: double.infinity,
          height: 54,
          alignment: AlignmentDirectional.centerStart,
          child: Row(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        selectedItems.isEmpty
                            ? widget.placeholder
                            : selectedItems.map((e) => e.label).join(", "),
                      ),
                    ],
                  ),
                ),
              ),
              Icon(
                Icons.keyboard_arrow_down,
                color: Theme.of(context).colorScheme.primary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _showMultiSelectBottomSheet() async {
    final result = await showModalBottomSheet<List<CustomDropdownItem>>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final tempSelected = List<CustomDropdownItem>.from(selectedItems);
        return StatefulBuilder(
          builder: (context, setStateBottom) {
            return Padding(
              padding: const EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: 30,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    height: 5,
                    width: 70,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade500.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  const SizedBox(height: 20),
                  // العنوان
                  Text(
                    widget.title?? S.of(context).dropdown_multi_select,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 20),

                  // قائمة الاختيارات
                  ...widget.options.map(
                    (option) => Column(
                      children: [
                        CheckboxListTile(
                          activeColor: Colors.transparent,
                          tileColor: Theme.of(context).scaffoldBackgroundColor.withValues(alpha: 0.3),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          selectedTileColor:
                              Theme.of(context).colorScheme.onPrimary,
                          contentPadding: const EdgeInsetsDirectional.only(
                            start: 20,
                            end: 10,
                          ),
                          side: BorderSide.none,
                          title: Text(
                            option.label,
                            style: TextStyle(
                              color: tempSelected.contains(option)
                                  ? Theme.of(context).colorScheme.primary
                                  : Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.color,
                              fontSize: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.fontSize,
                            ),
                          ),
                          selected: tempSelected.contains(option),
                          value: tempSelected.contains(option),
                          onChanged: (isChecked) {
                            setStateBottom(() {
                              if (isChecked == true) {
                                tempSelected.add(option);
                              } else {
                                tempSelected.remove(option);
                              }
                            });
                          },
                        ),
                        const SizedBox(height: 5),
                      ],
                    ),
                  ),

                  const SizedBox(height: 10),

                  // أزرار التحكم
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom().copyWith(
                          overlayColor: WidgetStateProperty.all(
                            Theme.of(context).colorScheme.onError,
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            Theme.of(context).colorScheme.error,
                          ),
                          padding: WidgetStateProperty.all(
                            const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 10,
                            ),
                          ),
                        ),
                        child: Text(S.of(context).cancel),
                        onPressed: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 10),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom().copyWith(
                          backgroundColor: WidgetStateProperty.all(
                            Theme.of(context).colorScheme.primary,
                          ),
                          foregroundColor: WidgetStateProperty.all(
                            Colors.white,
                          ),
                          padding: WidgetStateProperty.all(
                            const EdgeInsets.symmetric(
                              vertical: 10,
                              horizontal: 30,
                            ),
                          ),
                        ),
                        child: Text(S.of(context).confirm),
                        onPressed: () => Navigator.pop(context, tempSelected),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (result != null) {
      setState(() {
        selectedItems = result;
      });
      // Call the callback if provided
      widget.onChanged?.call(selectedItems);
    }
  }
}
