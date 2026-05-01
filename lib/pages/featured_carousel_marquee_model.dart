import '/flutter_flow/flutter_flow_util.dart';
import '/components/button_model.dart';
import '/components/product_marquee_card_model.dart';
import '/components/section_header2_model.dart';
import '/components/umkm_carousel_card_model.dart';
import 'package:flutter/material.dart';

class FeaturedCarouselMarqueeModel extends FlutterFlowModel {
  late ButtonModel buttonModel;
  late ProductMarqueeCardModel productMarqueeCardModel1;
  late ProductMarqueeCardModel productMarqueeCardModel2;
  late ProductMarqueeCardModel productMarqueeCardModel3;
  late ProductMarqueeCardModel productMarqueeCardModel4;
  late ProductMarqueeCardModel productMarqueeCardModel5;
  late SectionHeader2Model sectionHeader2Model1;
  late SectionHeader2Model sectionHeader2Model2;
  late UmkmCarouselCardModel umkmCarouselCardModel1;
  late UmkmCarouselCardModel umkmCarouselCardModel2;
  late UmkmCarouselCardModel umkmCarouselCardModel3;

  @override
  void initState(BuildContext context) {
    buttonModel = createModel(context, () => ButtonModel());
    productMarqueeCardModel1 =
        createModel(context, () => ProductMarqueeCardModel());
    productMarqueeCardModel2 =
        createModel(context, () => ProductMarqueeCardModel());
    productMarqueeCardModel3 =
        createModel(context, () => ProductMarqueeCardModel());
    productMarqueeCardModel4 =
        createModel(context, () => ProductMarqueeCardModel());
    productMarqueeCardModel5 =
        createModel(context, () => ProductMarqueeCardModel());
    sectionHeader2Model1 = createModel(context, () => SectionHeader2Model());
    sectionHeader2Model2 = createModel(context, () => SectionHeader2Model());
    umkmCarouselCardModel1 =
        createModel(context, () => UmkmCarouselCardModel());
    umkmCarouselCardModel2 =
        createModel(context, () => UmkmCarouselCardModel());
    umkmCarouselCardModel3 =
        createModel(context, () => UmkmCarouselCardModel());
  }

  @override
  void dispose() {
    buttonModel.dispose();
    productMarqueeCardModel1.dispose();
    productMarqueeCardModel2.dispose();
    productMarqueeCardModel3.dispose();
    productMarqueeCardModel4.dispose();
    productMarqueeCardModel5.dispose();
    sectionHeader2Model1.dispose();
    sectionHeader2Model2.dispose();
    umkmCarouselCardModel1.dispose();
    umkmCarouselCardModel2.dispose();
    umkmCarouselCardModel3.dispose();
  }
}
