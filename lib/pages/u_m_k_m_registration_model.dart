import '/flutter_flow/flutter_flow_util.dart';
import '/components/button_model.dart';
import '/components/form_section_header_model.dart';
import '/components/operating_hour_row_model.dart';
import '/components/text_field_model.dart';
import '/flutter_flow/form_field_controller.dart';
import 'package:flutter/material.dart';
import 'umkmregistration.dart' show UMKMRegistrationWidget;

class UMKMRegistrationModel extends FlutterFlowModel<UMKMRegistrationWidget> {
  // Dropdown state
  String? dropdownValue;
  FormFieldController<String>? dropdownValueController;

  // Sub-models
  late ButtonModel buttonModel1;
  late ButtonModel buttonModel2;
  late ButtonModel buttonModel3;
  late FormSectionHeaderModel formSectionHeaderModel1;
  late FormSectionHeaderModel formSectionHeaderModel2;
  late FormSectionHeaderModel formSectionHeaderModel3;
  late FormSectionHeaderModel formSectionHeaderModel4;
  late FormSectionHeaderModel formSectionHeaderModel5;
  late OperatingHourRowModel operatingHourRowModel1;
  late OperatingHourRowModel operatingHourRowModel2;
  late OperatingHourRowModel operatingHourRowModel3;
  late TextFieldModel textFieldModel1;
  late TextFieldModel textFieldModel2;
  late TextFieldModel textFieldModel3;
  late TextFieldModel textFieldModel4;
  late TextFieldModel textFieldModel5;
  late TextFieldModel textFieldModel6;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    buttonModel3 = createModel(context, () => ButtonModel());
    formSectionHeaderModel1 =
        createModel(context, () => FormSectionHeaderModel());
    formSectionHeaderModel2 =
        createModel(context, () => FormSectionHeaderModel());
    formSectionHeaderModel3 =
        createModel(context, () => FormSectionHeaderModel());
    formSectionHeaderModel4 =
        createModel(context, () => FormSectionHeaderModel());
    formSectionHeaderModel5 =
        createModel(context, () => FormSectionHeaderModel());
    operatingHourRowModel1 =
        createModel(context, () => OperatingHourRowModel());
    operatingHourRowModel2 =
        createModel(context, () => OperatingHourRowModel());
    operatingHourRowModel3 =
        createModel(context, () => OperatingHourRowModel());
    textFieldModel1 = createModel(context, () => TextFieldModel());
    textFieldModel2 = createModel(context, () => TextFieldModel());
    textFieldModel3 = createModel(context, () => TextFieldModel());
    textFieldModel4 = createModel(context, () => TextFieldModel());
    textFieldModel5 = createModel(context, () => TextFieldModel());
    textFieldModel6 = createModel(context, () => TextFieldModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
    formSectionHeaderModel1.dispose();
    formSectionHeaderModel2.dispose();
    formSectionHeaderModel3.dispose();
    formSectionHeaderModel4.dispose();
    formSectionHeaderModel5.dispose();
    operatingHourRowModel1.dispose();
    operatingHourRowModel2.dispose();
    operatingHourRowModel3.dispose();
    textFieldModel1.dispose();
    textFieldModel2.dispose();
    textFieldModel3.dispose();
    textFieldModel4.dispose();
    textFieldModel5.dispose();
    textFieldModel6.dispose();
  }
}
