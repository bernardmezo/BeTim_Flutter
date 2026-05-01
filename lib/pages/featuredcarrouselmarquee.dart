import '/components/button.dart';
import '/components/productmarqueecard.dart';
import '/components/sectionheader2.dart';
import '/components/umkmcarouselcard.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

export 'featured_carousel_marquee_model.dart';

class FeaturedCarouselMarqueeWidget extends StatefulWidget {
  const FeaturedCarouselMarqueeWidget({super.key});

  static String routeName = 'FeaturedCarouselMarquee';
  static String routePath = '/featuredCarouselMarquee';

  @override
  State<FeaturedCarouselMarqueeWidget> createState() =>
      _FeaturedCarouselMarqueeWidgetState();
}

class _FeaturedCarouselMarqueeWidgetState
    extends State<FeaturedCarouselMarqueeWidget> {
  late FeaturedCarouselMarqueeModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => FeaturedCarouselMarqueeModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 32),
                child: Container(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.only(),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 10,
                            sigmaY: 10,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).surface80,
                              shape: BoxShape.rectangle,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      24, 16, 24, 16),
                                  child: Container(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Container(
                                              width: 40,
                                              height: 40,
                                              decoration: BoxDecoration(
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primary,
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                shape: BoxShape.rectangle,
                                              ),
                                              alignment:
                                                  const AlignmentDirectional(
                                                      0, 0),
                                              child: const Icon(
                                                Icons.help,
                                                size: 24,
                                              ),
                                            ),
                                            Text(
                                              'BeTim',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .titleLarge
                                                  .override(
                                                    font: GoogleFonts.poppins(
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .titleLarge
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.w800,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .titleLarge
                                                            .fontStyle,
                                                    lineHeight: 1.3,
                                                  ),
                                            ),
                                          ].divide(const SizedBox(width: 8)),
                                        ),
                                        FlutterFlowIconButton(
                                          borderRadius: 8,
                                          buttonSize: 44,
                                          fillColor: Colors.transparent,
                                          icon: Icon(
                                            Icons.menu_rounded,
                                            color: FlutterFlowTheme.of(context)
                                                .primaryText,
                                            size: 28,
                                          ),
                                          onPressed: () {
                                            print('IconButton pressed ...');
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  height: 1,
                                  decoration: BoxDecoration(
                                    color:
                                        FlutterFlowTheme.of(context).alternate,
                                    shape: BoxShape.rectangle,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Stack(
                        alignment: const AlignmentDirectional(-1, -1),
                        children: [
                          SizedBox(
                            height: 400,
                            child: Stack(
                              alignment: const AlignmentDirectional(-1, -1),
                              children: [
                                Align(
                                  alignment:
                                      const AlignmentDirectional(-1.2, -0.5),
                                  child: ClipRect(
                                    child: ImageFiltered(
                                      imageFilter: ImageFilter.blur(
                                        sigmaX: 80,
                                        sigmaY: 80,
                                      ),
                                      child: Container(
                                        width: 300,
                                        height: 300,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .primary20,
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment:
                                      const AlignmentDirectional(1.2, 0.8),
                                  child: ClipRect(
                                    child: ImageFiltered(
                                      imageFilter: ImageFilter.blur(
                                        sigmaX: 100,
                                        sigmaY: 100,
                                      ),
                                      child: Container(
                                        width: 250,
                                        height: 250,
                                        decoration: BoxDecoration(
                                          color: FlutterFlowTheme.of(context)
                                              .accent15,
                                          shape: BoxShape.rectangle,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.all(24),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      wrapWithModel(
                                        model: _model.sectionHeader2Model1,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: SectionHeader2Widget(
                                          badge_icon: Icon(
                                            Icons.star_rounded,
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            size: 14,
                                          ),
                                          badge_text: 'UMKM PALING TOP',
                                          subtitle:
                                              'Jelajahi UMKM lokal terpercaya pilihan tim kami.',
                                          title: 'Pilihan Terbaik',
                                        ),
                                      ),
                                      SingleChildScrollView(
                                        scrollDirection: Axis.horizontal,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsetsDirectional
                                                      .fromSTEB(0, 0, 0, 16),
                                              child: Container(
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    wrapWithModel(
                                                      model: _model
                                                          .umkmCarouselCardModel1,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          UmkmCarouselCardWidget(
                                                        cat_bg:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        category: 'MAKANAN',
                                                        img_desc:
                                                            'https://dimg.dreamflow.cloud/v1/image/indonesian%20meatball%20soup%20bakso%20bowl',
                                                        name: 'Bakso Pak Budi',
                                                        rating: '4.8',
                                                      ),
                                                    ),
                                                    wrapWithModel(
                                                      model: _model
                                                          .umkmCarouselCardModel2,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          UmkmCarouselCardWidget(
                                                        cat_bg:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .secondary,
                                                        category: 'MINUMAN',
                                                        img_desc:
                                                            'https://dimg.dreamflow.cloud/v1/image/modern%20coffee%20shop%20interior%20barista',
                                                        name:
                                                            'Kopi Joko Mantap',
                                                        rating: '4.7',
                                                      ),
                                                    ),
                                                    wrapWithModel(
                                                      model: _model
                                                          .umkmCarouselCardModel3,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child:
                                                          UmkmCarouselCardWidget(
                                                        cat_bg:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .primary,
                                                        category: 'MAKANAN',
                                                        img_desc:
                                                            'https://dimg.dreamflow.cloud/v1/image/spicy%20fried%20chicken%20geprek%20plate',
                                                        name:
                                                            'Ayam Geprek Mantap',
                                                        rating: '4.6',
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ].divide(const SizedBox(height: 24)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            child: Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  24, 0, 24, 0),
                              child: Container(
                                child: wrapWithModel(
                                  model: _model.sectionHeader2Model2,
                                  updateCallback: () => safeSetState(() {}),
                                  child: SectionHeader2Widget(
                                    badge_icon: Icon(
                                      Icons.help,
                                      color:
                                          FlutterFlowTheme.of(context).primary,
                                      size: 14,
                                    ),
                                    badge_text: 'PRODUK PILIHAN',
                                    subtitle:
                                        'Produk yang paling banyak dicari oleh tetangga.',
                                    title: 'Best Seller Minggu Ini',
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Padding(
                                  padding: const EdgeInsetsDirectional.fromSTEB(
                                      0, 24, 0, 24),
                                  child: Container(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        wrapWithModel(
                                          model:
                                              _model.productMarqueeCardModel1,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: const ProductMarqueeCardWidget(
                                            category: 'Makanan',
                                            img_desc:
                                                'https://dimg.dreamflow.cloud/v1/image/bowl%20of%20bakso',
                                            name: 'Bakso Spesial',
                                            price: 'Rp 15.000',
                                            rating: '4.9',
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.productMarqueeCardModel2,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: const ProductMarqueeCardWidget(
                                            category: 'Minuman',
                                            img_desc:
                                                'https://dimg.dreamflow.cloud/v1/image/iced%20coffee%20milk',
                                            name: 'Kopi Susu Gula Aren',
                                            price: 'Rp 18.000',
                                            rating: '4.8',
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.productMarqueeCardModel3,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: const ProductMarqueeCardWidget(
                                            category: 'Makanan',
                                            img_desc:
                                                'https://dimg.dreamflow.cloud/v1/image/fried%20rice%20spicy',
                                            name: 'Nasi Goreng Gila',
                                            price: 'Rp 20.000',
                                            rating: '4.7',
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.productMarqueeCardModel4,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: const ProductMarqueeCardWidget(
                                            category: 'Minuman',
                                            img_desc:
                                                'https://dimg.dreamflow.cloud/v1/image/iced%20tea%20glass',
                                            name: 'Es Teh Manis',
                                            price: 'Rp 8.000',
                                            rating: '4.9',
                                          ),
                                        ),
                                        wrapWithModel(
                                          model:
                                              _model.productMarqueeCardModel5,
                                          updateCallback: () =>
                                              safeSetState(() {}),
                                          child: const ProductMarqueeCardWidget(
                                            category: 'Makanan',
                                            img_desc:
                                                'https://dimg.dreamflow.cloud/v1/image/crispy%20chicken%20spicy',
                                            name: 'Ayam Geprek',
                                            price: 'Rp 22.000',
                                            rating: '4.6',
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ].divide(const SizedBox(height: 24)),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(24),
                        child: Container(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context).primary,
                                  FlutterFlowTheme.of(context).primary
                                ],
                                stops: const [0, 1],
                                begin: const AlignmentDirectional(0, -1),
                                end: const AlignmentDirectional(0, 1),
                              ),
                              borderRadius: BorderRadius.circular(32),
                              shape: BoxShape.rectangle,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(32),
                              child: Container(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(16),
                                        shape: BoxShape.rectangle,
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8),
                                        child: Container(
                                          child: const Icon(
                                            Icons.store_rounded,
                                            size: 32,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Siap Tingkatkan Bisnis?',
                                          style: FlutterFlowTheme.of(context)
                                              .titleLarge
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight: FontWeight.w800,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .titleLarge
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight: FontWeight.w800,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleLarge
                                                        .fontStyle,
                                                lineHeight: 1.3,
                                              ),
                                        ),
                                        Text(
                                          'Bergabunglah dengan 10K+ mitra UMKM lainnya di BeTim.',
                                          style: FlutterFlowTheme.of(context)
                                              .bodyMedium
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .bodyMedium
                                                          .fontStyle,
                                                ),
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodyMedium
                                                        .fontStyle,
                                                lineHeight: 1.5,
                                              ),
                                        ),
                                      ].divide(const SizedBox(height: 4)),
                                    ),
                                    InkWell(
                                      splashColor: Colors.transparent,
                                      focusColor: Colors.transparent,
                                      hoverColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () async {
                                        context.pushNamed(
                                          UMKMRegistrationWidget.routeName,
                                          extra: <String, dynamic>{
                                            '__transition_info__':
                                                TransitionInfo(
                                              hasTransition: true,
                                              transitionType: PageTransitionType
                                                  .rightToLeft,
                                            ),
                                          },
                                        );
                                      },
                                      child: wrapWithModel(
                                        model: _model.buttonModel,
                                        updateCallback: () =>
                                            safeSetState(() {}),
                                        child: ButtonWidget(
                                          content: 'Daftar Sekarang',
                                          icon: Icon(
                                            Icons.arrow_forward_rounded,
                                            color: FlutterFlowTheme.of(context)
                                                .onSecondary,
                                            size: 16,
                                          ),
                                          icon_present: true,
                                          icon_end_present: false,
                                          on_tap: 'navigate:UMKMRegistration',
                                          variant: 'secondary',
                                          size: 'large',
                                          full_width: true,
                                          loading: false,
                                          disabled: false,
                                        ),
                                      ),
                                    ),
                                  ].divide(const SizedBox(height: 16)),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisSize: MainAxisSize.max,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.help,
                                  color: FlutterFlowTheme.of(context).primary40,
                                  size: 20,
                                ),
                                Text(
                                  'BeTim',
                                  style: FlutterFlowTheme.of(context)
                                      .titleMedium
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.w800,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .primary40,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w800,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .fontStyle,
                                        lineHeight: 1.4,
                                      ),
                                ),
                              ].divide(const SizedBox(width: 8)),
                            ),
                            Text(
                              '© 2026 BeTim. Made with ❤️ in Depok',
                              style: FlutterFlowTheme.of(context)
                                  .labelSmall
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .secondaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .fontStyle,
                                    lineHeight: 1.1,
                                  ),
                            ),
                          ].divide(const SizedBox(height: 16)),
                        ),
                      ),
                    ].divide(const SizedBox(height: 32)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
