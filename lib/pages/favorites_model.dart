import '/flutter_flow/flutter_flow_util.dart';
import '/components/button_model.dart';
import '/components/favorite_card_model.dart';
import 'package:flutter/material.dart';
import 'favorites.dart' show FavoritesWidget;

class FavoritesModel extends FlutterFlowModel<FavoritesWidget> {
  late ButtonModel buttonModel;
  late FavoriteCardModel favoriteCardModel1;
  late FavoriteCardModel favoriteCardModel2;
  late FavoriteCardModel favoriteCardModel3;
  late FavoriteCardModel favoriteCardModel4;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
    favoriteCardModel1 = createModel(context, () => FavoriteCardModel());
    favoriteCardModel2 = createModel(context, () => FavoriteCardModel());
    favoriteCardModel3 = createModel(context, () => FavoriteCardModel());
    favoriteCardModel4 = createModel(context, () => FavoriteCardModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
    favoriteCardModel1.dispose();
    favoriteCardModel2.dispose();
    favoriteCardModel3.dispose();
    favoriteCardModel4.dispose();
  }
}
