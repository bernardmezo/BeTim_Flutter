import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'operatinghourrow.dart' show OperatingHourRowWidget;

class OperatingHourRowModel extends FlutterFlowModel<OperatingHourRowWidget> {
  late FlutterFlowModel textFieldModel1;
  late FlutterFlowModel textFieldModel2;
  late FlutterFlowModel textFieldModel3;

  @override
  void initState(BuildContext context) {
    textFieldModel1 = createModel(context, () => _EmptyModel());
    textFieldModel2 = createModel(context, () => _EmptyModel());
    textFieldModel3 = createModel(context, () => _EmptyModel());
  }

  @override
  void dispose() {
    textFieldModel1.dispose();
    textFieldModel2.dispose();
    textFieldModel3.dispose();
  }
}

class _EmptyModel extends FlutterFlowModel {
  @override
  void initState(BuildContext context) {}
  @override
  void dispose() {}
}
