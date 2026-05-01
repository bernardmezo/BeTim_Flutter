import '/components/textfield.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';

import 'operating_hour_row_model.dart';
export 'operating_hour_row_model.dart';

class OperatingHourRowWidget extends StatefulWidget {
  const OperatingHourRowWidget({
    super.key,
    String? close,
    String? day,
    String? open,
  })  : close = close ?? '21:00',
        day = day ?? 'Senin',
        open = open ?? '09:00';

  final String close;
  final String day;
  final String open;

  @override
  State<OperatingHourRowWidget> createState() => _OperatingHourRowWidgetState();
}

class _OperatingHourRowWidgetState extends State<OperatingHourRowWidget> {
  late OperatingHourRowModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OperatingHourRowModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 8),
      child: Container(
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              flex: 2,
              child: wrapWithModel(
                model: _model.textFieldModel1,
                updateCallback: () => safeSetState(() {}),
                child: TextFieldWidget(
                  label: false,
                  helper: false,
                  hint: 'Hari',
                  value: valueOrDefault<String>(
                    widget.day,
                    'Senin',
                  ),
                  leading_icon_present: false,
                  trailing_icon_present: false,
                  bg: FlutterFlowTheme.of(context).background50,
                  max_lines: 4,
                  variant: 'outlined',
                  error: false,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: wrapWithModel(
                model: _model.textFieldModel2,
                updateCallback: () => safeSetState(() {}),
                child: TextFieldWidget(
                  label: false,
                  helper: false,
                  hint: '08:00',
                  value: valueOrDefault<String>(
                    widget.open,
                    '09:00',
                  ),
                  leading_icon_present: false,
                  trailing_icon_present: false,
                  bg: FlutterFlowTheme.of(context).background50,
                  max_lines: 4,
                  variant: 'outlined',
                  error: false,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: wrapWithModel(
                model: _model.textFieldModel3,
                updateCallback: () => safeSetState(() {}),
                child: TextFieldWidget(
                  label: false,
                  helper: false,
                  hint: '21:00',
                  value: valueOrDefault<String>(
                    widget.close,
                    '21:00',
                  ),
                  leading_icon_present: false,
                  trailing_icon_present: false,
                  bg: FlutterFlowTheme.of(context).background50,
                  max_lines: 4,
                  variant: 'outlined',
                  error: false,
                ),
              ),
            ),
            FlutterFlowIconButton(
              borderRadius: 8,
              buttonSize: 40,
              fillColor: Colors.transparent,
              icon: Icon(
                Icons.delete_outline_rounded,
                color: FlutterFlowTheme.of(context).error,
                size: 20,
              ),
              onPressed: () {
                print('IconButton pressed ...');
              },
            ),
          ].divide(const SizedBox(width: 8)),
        ),
      ),
    );
  }
}
