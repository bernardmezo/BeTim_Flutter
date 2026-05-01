import '/flutter_flow/flutter_flow_util.dart';
import '/components/button_model.dart';
import '/components/nav_item_model.dart';
import '/components/policy_section_model.dart';
import 'package:flutter/material.dart';
import 'privacypolicy.dart' show PrivacyPolicyWidget;

class PrivacyPolicyModel extends FlutterFlowModel<PrivacyPolicyWidget> {
  late ButtonModel buttonModel;
  late NavItemModel navItemModel1;
  late NavItemModel navItemModel2;
  late NavItemModel navItemModel3;
  late PolicySectionModel policySectionModel1;
  late PolicySectionModel policySectionModel2;
  late PolicySectionModel policySectionModel3;
  late PolicySectionModel policySectionModel4;
  late PolicySectionModel policySectionModel5;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
    navItemModel1 = createModel(context, () => NavItemModel());
    navItemModel2 = createModel(context, () => NavItemModel());
    navItemModel3 = createModel(context, () => NavItemModel());
    policySectionModel1 = createModel(context, () => PolicySectionModel());
    policySectionModel2 = createModel(context, () => PolicySectionModel());
    policySectionModel3 = createModel(context, () => PolicySectionModel());
    policySectionModel4 = createModel(context, () => PolicySectionModel());
    policySectionModel5 = createModel(context, () => PolicySectionModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
    navItemModel1.dispose();
    navItemModel2.dispose();
    navItemModel3.dispose();
    policySectionModel1.dispose();
    policySectionModel2.dispose();
    policySectionModel3.dispose();
    policySectionModel4.dispose();
    policySectionModel5.dispose();
  }
}
