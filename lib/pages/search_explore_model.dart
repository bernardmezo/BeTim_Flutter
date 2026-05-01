import '/flutter_flow/flutter_flow_util.dart';
import '/components/button_model.dart';
import '/components/business_card_model.dart';
import '/components/text_field_model.dart';
import 'package:flutter/material.dart';
import 'searchexplore.dart' show SearchExploreWidget;

class SearchExploreModel extends FlutterFlowModel<SearchExploreWidget> {
  late ButtonModel buttonModel;
  late BusinessCardModel businessCardModel1;
  late BusinessCardModel businessCardModel2;
  late BusinessCardModel businessCardModel3;
  late TextFieldModel textFieldModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
    businessCardModel1 = createModel(context, () => BusinessCardModel());
    businessCardModel2 = createModel(context, () => BusinessCardModel());
    businessCardModel3 = createModel(context, () => BusinessCardModel());
    textFieldModel = createModel(context, () => TextFieldModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
    businessCardModel1.dispose();
    businessCardModel2.dispose();
    businessCardModel3.dispose();
    textFieldModel.dispose();
  }
}
