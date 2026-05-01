import 'package:flutter/material.dart';
import 'form_field_controller.dart';

class FlutterFlowDropDown<T> extends StatefulWidget {
  const FlutterFlowDropDown({
    super.key,
    required this.controller,
    this.hintText,
    this.searchHintText,
    this.searchTextStyle,
    required this.options,
    this.optionLabels,
    this.onChanged,
    this.icon,
    this.width,
    this.height,
    this.fillColor,
    this.textStyle,
    this.elevation,
    this.borderWidth = 0,
    this.borderRadius = 8,
    this.borderColor = Colors.transparent,
    this.margin,
    this.hidesUnderline = true,
    this.disabled = false,
    this.isSearchable = false,
    this.isMultiSelect = false,
    this.isOverButton = false,
    this.labelText,
    this.labelTextStyle,
  });

  final FormFieldController<T> controller;
  final String? hintText;
  final String? searchHintText;
  final TextStyle? searchTextStyle;
  final List<T> options;
  final List<String>? optionLabels;
  final Function(T?)? onChanged;
  final Widget? icon;
  final double? width;
  final double? height;
  final Color? fillColor;
  final TextStyle? textStyle;
  final int? elevation;
  final double borderWidth;
  final double borderRadius;
  final Color borderColor;
  final EdgeInsetsGeometry? margin;
  final bool hidesUnderline;
  final bool disabled;
  final bool isSearchable;
  final bool isMultiSelect;
  final bool isOverButton;
  final String? labelText;
  final TextStyle? labelTextStyle;

  @override
  State<FlutterFlowDropDown<T>> createState() => _FlutterFlowDropDownState<T>();
}

class _FlutterFlowDropDownState<T> extends State<FlutterFlowDropDown<T>> {
  @override
  Widget build(BuildContext context) {
    final currentValue = widget.controller.value;
    return Container(
      width: widget.width,
      height: widget.height,
      decoration: BoxDecoration(
        color: widget.fillColor,
        borderRadius: BorderRadius.circular(widget.borderRadius),
        border: Border.all(
          color: widget.borderColor,
          width: widget.borderWidth,
        ),
      ),
      child: Padding(
        padding: widget.margin ?? EdgeInsets.zero,
        child: DropdownButtonHideUnderline(
          child: DropdownButton<T>(
            value: widget.options.contains(currentValue) ? currentValue : null,
            hint: widget.hintText != null
                ? Text(widget.hintText!, style: widget.textStyle)
                : null,
            items: widget.options.asMap().entries.map((entry) {
              final index = entry.key;
              final option = entry.value;
              final label = widget.optionLabels != null &&
                      index < widget.optionLabels!.length
                  ? widget.optionLabels![index]
                  : option.toString();
              return DropdownMenuItem<T>(
                value: option,
                child: Text(label, style: widget.textStyle),
              );
            }).toList(),
            onChanged: widget.disabled
                ? null
                : (value) {
                    widget.controller.value = value;
                    widget.onChanged?.call(value);
                  },
            icon: widget.icon,
            elevation: widget.elevation ?? 8,
            isExpanded: true,
          ),
        ),
      ),
    );
  }
}
