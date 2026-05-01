import '/flutter_flow/flutter_flow_util.dart';
import '/components/button_model.dart';
import '/components/info_tile_model.dart';
import '/components/product_card_model.dart';
import '/components/review_item_model.dart';
import 'package:flutter/material.dart';
import 'businessdetail.dart' show BusinessDetailWidget;

class BusinessDetailModel extends FlutterFlowModel<BusinessDetailWidget> {
  late ButtonModel buttonModel1;
  late ButtonModel buttonModel2;
  late InfoTileModel infoTileModel1;
  late InfoTileModel infoTileModel2;
  late InfoTileModel infoTileModel3;
  late ProductCardModel productCardModel1;
  late ProductCardModel productCardModel2;
  late ProductCardModel productCardModel3;
  late ProductCardModel productCardModel4;
  late ReviewItemModel reviewItemModel1;
  late ReviewItemModel reviewItemModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    infoTileModel1 = createModel(context, () => InfoTileModel());
    infoTileModel2 = createModel(context, () => InfoTileModel());
    infoTileModel3 = createModel(context, () => InfoTileModel());
    productCardModel1 = createModel(context, () => ProductCardModel());
    productCardModel2 = createModel(context, () => ProductCardModel());
    productCardModel3 = createModel(context, () => ProductCardModel());
    productCardModel4 = createModel(context, () => ProductCardModel());
    reviewItemModel1 = createModel(context, () => ReviewItemModel());
    reviewItemModel2 = createModel(context, () => ReviewItemModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
    infoTileModel1.dispose();
    infoTileModel2.dispose();
    infoTileModel3.dispose();
    productCardModel1.dispose();
    productCardModel2.dispose();
    productCardModel3.dispose();
    productCardModel4.dispose();
    reviewItemModel1.dispose();
    reviewItemModel2.dispose();
  }
}
