import '/flutter_flow/flutter_flow_model.dart';
import 'package:flutter/material.dart';
import 'textfield.dart' show TextFieldWidget;

class TextFieldModel extends FlutterFlowModel<TextFieldWidget> {
  // State fields
  FocusNode? inputFocusNode;
  TextEditingController? inputTextController;
  String? Function(BuildContext, String?)? inputTextControllerValidator;

  @override
  void initState(BuildContext context) {
    inputFocusNode = FocusNode();
    inputTextController = TextEditingController();
  }

  @override
  void dispose() {
    inputFocusNode?.dispose();
    inputTextController?.dispose();
  }
}
