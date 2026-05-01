import '/flutter_flow/flutter_flow_util.dart';
import '/components/category_chip_model.dart';
import '/components/floating_business_card_model.dart';
import '/components/section_header_model.dart';
import '/components/button_model.dart';
import 'package:flutter/material.dart';
import 'home.dart' show HomeWidget;

class HomeModel extends FlutterFlowModel<HomeWidget> {
  // Sub-models
  late CategoryChipModel categoryChipModel1;
  late CategoryChipModel categoryChipModel2;
  late CategoryChipModel categoryChipModel3;
  late CategoryChipModel categoryChipModel4;
  late FloatingBusinessCardModel floatingBusinessCardModel1;
  late FloatingBusinessCardModel floatingBusinessCardModel2;
  late SectionHeaderModel sectionHeaderModel;
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    categoryChipModel1 = createModel(context, () => CategoryChipModel());
    categoryChipModel2 = createModel(context, () => CategoryChipModel());
    categoryChipModel3 = createModel(context, () => CategoryChipModel());
    categoryChipModel4 = createModel(context, () => CategoryChipModel());
    floatingBusinessCardModel1 =
        createModel(context, () => FloatingBusinessCardModel());
    floatingBusinessCardModel2 =
        createModel(context, () => FloatingBusinessCardModel());
    sectionHeaderModel = createModel(context, () => SectionHeaderModel());
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    categoryChipModel1.dispose();
    categoryChipModel2.dispose();
    categoryChipModel3.dispose();
    categoryChipModel4.dispose();
    floatingBusinessCardModel1.dispose();
    floatingBusinessCardModel2.dispose();
    sectionHeaderModel.dispose();
    buttonModel.dispose();
  }
}
