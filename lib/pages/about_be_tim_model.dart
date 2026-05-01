import '/flutter_flow/flutter_flow_util.dart';
import '/components/button_model.dart';
import '/components/stat_card_model.dart';
import '/components/team_card_model.dart';
import '/components/vision_card_model.dart';
import 'package:flutter/material.dart';
import 'aboutbetim.dart' show AboutBeTimWidget;

class AboutBeTimModel extends FlutterFlowModel<AboutBeTimWidget> {
  late ButtonModel buttonModel1;
  late ButtonModel buttonModel2;
  late ButtonModel buttonModel3;
  late StatCardModel statCardModel1;
  late StatCardModel statCardModel2;
  late StatCardModel statCardModel3;
  late StatCardModel statCardModel4;
  late TeamCardModel teamCardModel1;
  late TeamCardModel teamCardModel2;
  late TeamCardModel teamCardModel3;
  late VisionCardModel visionCardModel1;
  late VisionCardModel visionCardModel2;
  late VisionCardModel visionCardModel3;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    buttonModel3 = createModel(context, () => ButtonModel());
    statCardModel1 = createModel(context, () => StatCardModel());
    statCardModel2 = createModel(context, () => StatCardModel());
    statCardModel3 = createModel(context, () => StatCardModel());
    statCardModel4 = createModel(context, () => StatCardModel());
    teamCardModel1 = createModel(context, () => TeamCardModel());
    teamCardModel2 = createModel(context, () => TeamCardModel());
    teamCardModel3 = createModel(context, () => TeamCardModel());
    visionCardModel1 = createModel(context, () => VisionCardModel());
    visionCardModel2 = createModel(context, () => VisionCardModel());
    visionCardModel3 = createModel(context, () => VisionCardModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
    statCardModel1.dispose();
    statCardModel2.dispose();
    statCardModel3.dispose();
    statCardModel4.dispose();
    teamCardModel1.dispose();
    teamCardModel2.dispose();
    teamCardModel3.dispose();
    visionCardModel1.dispose();
    visionCardModel2.dispose();
    visionCardModel3.dispose();
  }
}
