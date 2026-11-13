import 'package:chronova/core/themes/colors.dart';
import 'package:chronova/features/on_boarding/domain/models/custom_dropdown_item.dart';
import 'package:flutter/material.dart';

class CustomDropdownMenu extends StatefulWidget {
  const CustomDropdownMenu({
    required this.hint,
    required this.items,
    required this.onSelected,
    this.disabled = false,
    this.initialValue,
    super.key,
  });

  final String hint;
  final List<CustomDropdownItem> items;
  final ValueChanged<dynamic>? onSelected;
  final bool disabled;
  final dynamic initialValue;

  @override
  State<CustomDropdownMenu> createState() => _CustomDropdownMenuState();
}

class _CustomDropdownMenuState extends State<CustomDropdownMenu> {
  final TextEditingController _controller = TextEditingController();
  dynamic _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.initialValue;
    _setInitialLabel();
  }

  @override
  void didUpdateWidget(CustomDropdownMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue != oldWidget.initialValue) {
      _selectedValue = widget.initialValue;
      _setInitialLabel();
    } else if (widget.items != oldWidget.items) {
      // Items changed (e.g. language change), update label for current value
      _setInitialLabel();
    }
  }

  void _setInitialLabel() {
    if (_selectedValue != null) {
      try {
        final item = widget.items.firstWhere(
          (item) => item.value == _selectedValue,
        );
        _controller.text = item.label;
      } catch (_) {
        // value might not exist in new items or at all
        // keep current text or clear it?
        // _controller.text = ""; 
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: widget.disabled ? 0.5 : 1.0,
      child: IgnorePointer(
        ignoring: widget.disabled,
        child: DropdownMenu<dynamic>(
          controller: _controller,
          enabled: !widget.disabled,
          initialSelection: widget.initialValue,
          textStyle: Theme.of(context).textTheme.bodyMedium,
          width: double.infinity,
          alignmentOffset: Offset(0, 10),
          trailingIcon: Icon(
            Icons.keyboard_arrow_down,
            color: AppColors.primary,
            size: 24,
          ),
          selectedTrailingIcon: Icon(
            Icons.keyboard_arrow_up,
            color: AppColors.primary,
            size: 24,
          ),
          hintText: widget.hint,
          menuStyle: Theme.of(context).dropdownMenuTheme.menuStyle?.copyWith(
            maximumSize: WidgetStateProperty.all(
              Size(MediaQuery.sizeOf(context).width - 40, 200),
            ),
          ),
          onSelected: (value) {
            setState(() {
              _selectedValue = value;
            });
            widget.onSelected!(value);
          },
          dropdownMenuEntries: [
            for (var item in widget.items)
              DropdownMenuEntry(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith((states) {
                    if (states.contains(WidgetState.focused)) {
                      return Theme.of(context).colorScheme.onPrimary;
                    }
                    return Colors.transparent;
                  }),
                  foregroundColor: WidgetStateProperty.all(
                    Theme.of(context).textTheme.bodyMedium?.color,
                  ),
                  textStyle: WidgetStateProperty.all(
                    Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                value: item.value,
                label: item.label,
              ),
          ],
        ),
      ),
    );
  }
}
