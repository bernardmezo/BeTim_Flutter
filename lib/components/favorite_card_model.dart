import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'favoritecard.dart' show FavoriteCardWidget;

class FavoriteCardModel extends FlutterFlowModel<FavoriteCardWidget> {
  late FlutterFlowModel buttonModel;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => _EmptyModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
  }
}

class _EmptyModel extends FlutterFlowModel {
  @override
  void initState(BuildContext context) {}
  @override
  void dispose() {}
}
