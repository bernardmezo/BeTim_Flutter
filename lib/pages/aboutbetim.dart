import '/components/button.dart';
import '/components/statcard.dart';
import '/components/teamcard.dart';
import '/components/visioncard.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_palette/material_palette.dart';
import '../main.dart';

export 'about_be_tim_model.dart';

class AboutBeTimWidget extends StatefulWidget {
  const AboutBeTimWidget({super.key});

  static String routeName = 'AboutBeTim';
  static String routePath = '/aboutBeTim';

  @override
  State<AboutBeTimWidget> createState() => _AboutBeTimWidgetState();
}

class _AboutBeTimWidgetState extends State<AboutBeTimWidget> {
  late AboutBeTimModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AboutBeTimModel());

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
              ClipRRect(
                borderRadius: const BorderRadius.only(),
                child: BackdropFilter(
                  filter: ImageFilter.blur(
                    sigmaX: 10,
                    sigmaY: 10,
                  ),
                  child: Container(
                    height: 80,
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
                              24, 0, 24, 0),
                          child: Container(
                            child: Container(
                              height: 79,
                              alignment: const AlignmentDirectional(0, 0),
                              child: Row(
                                mainAxisSize: MainAxisSize.max,
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              FlutterFlowTheme.of(context)
                                                  .primary,
                                              FlutterFlowTheme.of(context)
                                                  .secondary
                                            ],
                                            stops: const [0, 1],
                                            begin: const AlignmentDirectional(
                                                1, 1),
                                            end: const AlignmentDirectional(
                                                -1, -1),
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          shape: BoxShape.rectangle,
                                        ),
                                        alignment:
                                            const AlignmentDirectional(0, 0),
                                        child: Icon(
                                          Icons.help,
                                          color: FlutterFlowTheme.of(context)
                                              .onPrimary,
                                          size: 18,
                                        ),
                                      ),
                                      Text(
                                        'BeTim',
                                        style: FlutterFlowTheme.of(context)
                                            .titleLarge
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.w800,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleLarge
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.w800,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleLarge
                                                      .fontStyle,
                                              lineHeight: 1.3,
                                            ),
                                      ),
                                    ].divide(const SizedBox(width: 8)),
                                  ),
                                  FlutterFlowIconButton(
                                    borderRadius: 8,
                                    buttonSize: 40,
                                    fillColor: Colors.transparent,
                                    icon: Icon(
                                      Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Icons.light_mode_rounded
                                          : Icons.dark_mode_rounded,
                                      color: FlutterFlowTheme.of(context)
                                          .primaryText,
                                      size: 24,
                                    ),
                                    onPressed: () {
                                      if (BeTim.themeNotifier.value ==
                                          ThemeMode.dark) {
                                        BeTim.themeNotifier.value =
                                            ThemeMode.light;
                                      } else {
                                        BeTim.themeNotifier.value =
                                            ThemeMode.dark;
                                      }
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Container(
                          height: 1,
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).alternate,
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
                  LayoutBuilder(
                    builder: (context, constraints) {
                      return FbmGradientShaderFill(
                        width: constraints.maxWidth.isFinite
                            ? constraints.maxWidth
                            : 200.0,
                        height: 200,
                        params: ShaderParams(values: {
                          'gradientAngle': 135,
                          'gradientScale': 0.89,
                          'gradientOffset': 0,
                          'noiseIntensity': 0.32,
                          'ditherStrength': 2.51,
                          'ditherScale': 0.29,
                          'animSpeed': 1.46,
                          'octaves': 6.06,
                          'lacunarity': 2.35,
                          'persistence': 0.5,
                          'noiseScale': 6.36,
                          'colorCount': 7,
                          'softness': 0,
                          'exposure': 1,
                          'contrast': 1,
                          'bumpStrength': 0,
                          'lightDirX': 0.55,
                          'lightDirY': 0.45,
                          'lightDirZ': 1,
                          'lightIntensity': 1.15,
                          'ambient': 0.7,
                          'specular': 0.29,
                          'shininess': 40.76,
                          'metallic': 1,
                          'roughness': 1,
                          'edgeFade': 1.72,
                          'edgeFadeMode': 0,
                          'sharpness': 2.2
                        }, colors: {
                          'color0': FlutterFlowTheme.of(context)
                              .primary
                              .withValues(alpha: 0.2),
                          'color1':
                              FlutterFlowTheme.of(context).secondaryBackground,
                          'color2': Color(0x33FACC15),
                          'color3':
                              FlutterFlowTheme.of(context).primaryBackground,
                          'color4':
                              FlutterFlowTheme.of(context).secondaryBackground,
                          'color5':
                              FlutterFlowTheme.of(context).primaryBackground,
                          'color6':
                              FlutterFlowTheme.of(context).secondaryBackground,
                          'color7': Colors.transparent,
                          'color8': Colors.transparent,
                          'color9': Colors.transparent
                        }),
                        animationMode: ShaderAnimationMode.continuous,
                        cache: false,
                      );
                    },
                  ),
                  Padding(
                    padding:
                        const EdgeInsetsDirectional.fromSTEB(24, 40, 24, 40),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context)
                                .primary
                                .withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(9999),
                            shape: BoxShape.rectangle,
                            border: Border.all(
                              color: FlutterFlowTheme.of(context)
                                  .primary
                                  .withValues(alpha: 0.3),
                              width: 1,
                            ),
                          ),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                16, 8, 16, 8),
                            child: Container(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.info_rounded,
                                    color:
                                        FlutterFlowTheme.of(context).onSurface,
                                    size: 14,
                                  ),
                                  Text(
                                    'PLATFORM UMKM TERPERCAYA',
                                    style: FlutterFlowTheme.of(context)
                                        .labelSmall
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .labelSmall
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .onSurface,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                          lineHeight: 1.1,
                                        ),
                                  ),
                                ].divide(const SizedBox(width: 4)),
                              ),
                            ),
                          ),
                        ),
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              'Memberdayakan',
                              textAlign: TextAlign.center,
                              style: FlutterFlowTheme.of(context)
                                  .headlineLarge
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w800,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                    lineHeight: 1.1,
                                  ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    FlutterFlowTheme.of(context).primary,
                                    FlutterFlowTheme.of(context).success
                                  ],
                                  stops: const [0, 1],
                                  begin: const AlignmentDirectional(-1, 0),
                                  end: const AlignmentDirectional(1, 0),
                                ),
                                shape: BoxShape.rectangle,
                              ),
                              child: Text(
                                'UMKM Lokal',
                                textAlign: TextAlign.center,
                                style: FlutterFlowTheme.of(context)
                                    .headlineLarge
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.w800,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineLarge
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w800,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                      lineHeight: 1.1,
                                    ),
                              ),
                            ),
                          ].divide(const SizedBox(height: 8)),
                        ),
                        Text(
                          'BeTim hadir untuk menjembatani kesenjangan antara pelaku usaha lokal dengan teknologi modern di Beji Timur.',
                          textAlign: TextAlign.center,
                          style: FlutterFlowTheme.of(context)
                              .bodyLarge
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyLarge
                                      .fontStyle,
                                ),
                                color:
                                    FlutterFlowTheme.of(context).secondaryText,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyLarge
                                    .fontStyle,
                                lineHeight: 1.6,
                              ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            InkWell(
                              splashColor: Colors.transparent,
                              focusColor: Colors.transparent,
                              hoverColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              onTap: () async {
                                context.pushNamed(
                                  SearchExploreWidget.routeName,
                                  extra: <String, dynamic>{
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.rightToLeft,
                                    ),
                                  },
                                );
                              },
                              child: wrapWithModel(
                                model: _model.buttonModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: ButtonWidget(
                                  content: 'Jelajahi Toko',
                                  icon: Icon(
                                    Icons.arrow_forward,
                                    color:
                                        FlutterFlowTheme.of(context).onPrimary,
                                    size: 16,
                                  ),
                                  icon_present: true,
                                  icon_end_present: false,
                                  on_tap: 'navigate:StoreDirectory',
                                  variant: 'primary',
                                  size: 'medium',
                                  full_width: false,
                                  loading: false,
                                  disabled: false,
                                ),
                              ),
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
                                    '__transition_info__': TransitionInfo(
                                      hasTransition: true,
                                      transitionType:
                                          PageTransitionType.rightToLeft,
                                    ),
                                  },
                                );
                              },
                              child: wrapWithModel(
                                model: _model.buttonModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: const ButtonWidget(
                                  content: 'Daftar UMKM',
                                  icon_present: false,
                                  icon_end_present: false,
                                  on_tap: 'navigate:UMKMRegistration',
                                  variant: 'outline',
                                  size: 'medium',
                                  full_width: false,
                                  loading: false,
                                  disabled: false,
                                ),
                              ),
                            ),
                          ].divide(const SizedBox(width: 16)),
                        ),
                      ].divide(const SizedBox(height: 24)),
                    ),
                  ),
                ],
              ),
              Container(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 0, 24, 40),
                  child: Container(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.statCardModel1,
                                updateCallback: () => safeSetState(() {}),
                                child: StatCardWidget(
                                  bg_light: FlutterFlowTheme.of(context)
                                      .primary
                                      .withValues(alpha: 0.1),
                                  color: FlutterFlowTheme.of(context).primary,
                                  icon: Icon(
                                    Icons.store,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24,
                                  ),
                                  label: 'Mitra UMKM',
                                  value: '10+',
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.statCardModel2,
                                updateCallback: () => safeSetState(() {}),
                                child: StatCardWidget(
                                  bg_light:
                                      FlutterFlowTheme.of(context).success10,
                                  color: FlutterFlowTheme.of(context).success,
                                  icon: Icon(
                                    Icons.group,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24,
                                  ),
                                  label: 'Pelanggan',
                                  value: '50+',
                                ),
                              ),
                            ),
                          ].divide(const SizedBox(width: 16)),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.statCardModel3,
                                updateCallback: () => safeSetState(() {}),
                                child: StatCardWidget(
                                  bg_light:
                                      FlutterFlowTheme.of(context).accent10,
                                  color: FlutterFlowTheme.of(context).tertiary,
                                  icon: Icon(
                                    Icons.star,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24,
                                  ),
                                  label: 'Rating',
                                  value: '4.9',
                                ),
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: wrapWithModel(
                                model: _model.statCardModel4,
                                updateCallback: () => safeSetState(() {}),
                                child: StatCardWidget(
                                  bg_light: const Color(0x1AF97316),
                                  color: const Color(0xFFF97316),
                                  icon: Icon(
                                    Icons.help,
                                    color: FlutterFlowTheme.of(context).primary,
                                    size: 24,
                                  ),
                                  label: 'Kepuasan',
                                  value: '98%',
                                ),
                              ),
                            ),
                          ].divide(const SizedBox(width: 16)),
                        ),
                      ].divide(const SizedBox(height: 16)),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: FlutterFlowTheme.of(context).primary10,
                            borderRadius: BorderRadius.circular(12),
                            shape: BoxShape.rectangle,
                          ),
                          child: Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                12, 6, 12, 6),
                            child: Container(
                              child: Text(
                                'Visi & Nilai',
                                style: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .override(
                                      font: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                      ),
                                      color: FlutterFlowTheme.of(context)
                                          .onPrimary,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.bold,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                      lineHeight: 1.1,
                                    ),
                              ),
                            ),
                          ),
                        ),
                        Text(
                          'Masa Depan Ekonomi Lokal',
                          style: FlutterFlowTheme.of(context)
                              .titleLarge
                              .override(
                                font: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w800,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).primaryText,
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w800,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .titleLarge
                                    .fontStyle,
                                lineHeight: 1.3,
                              ),
                        ),
                      ].divide(const SizedBox(height: 4)),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        wrapWithModel(
                          model: _model.visionCardModel1,
                          updateCallback: () => safeSetState(() {}),
                          child: VisionCardWidget(
                            c1: FlutterFlowTheme.of(context).primary,
                            c2: FlutterFlowTheme.of(context).tertiary,
                            description:
                                'Mendigitalisasi UMKM lokal agar lebih mudah dijangkau oleh masyarakat luas.',
                            icon: Icon(
                              Icons.help,
                              color: FlutterFlowTheme.of(context).onPrimary,
                              size: 28,
                            ),
                            title: 'Misi Kami',
                          ),
                        ),
                        wrapWithModel(
                          model: _model.visionCardModel2,
                          updateCallback: () => safeSetState(() {}),
                          child: VisionCardWidget(
                            c1: FlutterFlowTheme.of(context).tertiary,
                            c2: FlutterFlowTheme.of(context).success,
                            description:
                                'Membangun ekosistem yang saling mendukung antara penjual dan pembeli.',
                            icon: Icon(
                              Icons.groups,
                              color: FlutterFlowTheme.of(context).onPrimary,
                              size: 28,
                            ),
                            title: 'Komunitas',
                          ),
                        ),
                        wrapWithModel(
                          model: _model.visionCardModel3,
                          updateCallback: () => safeSetState(() {}),
                          child: VisionCardWidget(
                            c1: FlutterFlowTheme.of(context).success,
                            c2: FlutterFlowTheme.of(context).primary,
                            description:
                                'Memberikan layanan terbaik untuk pertumbuhan bisnis kecil menengah.',
                            icon: Icon(
                              Icons.favorite,
                              color: FlutterFlowTheme.of(context).onPrimary,
                              size: 28,
                            ),
                            title: 'Dedikasi',
                          ),
                        ),
                      ].divide(const SizedBox(height: 16)),
                    ),
                  ].divide(const SizedBox(height: 24)),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).surface40,
                  shape: BoxShape.rectangle,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: FlutterFlowTheme.of(context).accent10,
                              borderRadius: BorderRadius.circular(12),
                              shape: BoxShape.rectangle,
                            ),
                            child: Padding(
                              padding: const EdgeInsetsDirectional.fromSTEB(
                                  12, 6, 12, 6),
                              child: Container(
                                child: Text(
                                  'Tim Kami',
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .onSurface,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelSmall
                                            .fontStyle,
                                        lineHeight: 1.1,
                                      ),
                                ),
                              ),
                            ),
                          ),
                          Text(
                            'Dibalik Layar BeTim',
                            style: FlutterFlowTheme.of(context)
                                .titleLarge
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                  ),
                                  color:
                                      FlutterFlowTheme.of(context).primaryText,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w800,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleLarge
                                      .fontStyle,
                                  lineHeight: 1.3,
                                ),
                          ),
                        ].divide(const SizedBox(height: 4)),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          wrapWithModel(
                            model: _model.teamCardModel1,
                            updateCallback: () => safeSetState(() {}),
                            child: const TeamCardWidget(
                              name: 'Hari Bernardo',
                              role: 'Founder & CEO',
                            ),
                          ),
                          wrapWithModel(
                            model: _model.teamCardModel2,
                            updateCallback: () => safeSetState(() {}),
                            child: const TeamCardWidget(
                              name: 'Yovana Ibnu Sina',
                              role: 'Marketing Director',
                            ),
                          ),
                          wrapWithModel(
                            model: _model.teamCardModel3,
                            updateCallback: () => safeSetState(() {}),
                            child: const TeamCardWidget(
                              name: 'Putra Nugraha',
                              role: 'UI/UX',
                            ),
                          ),
                        ],
                      ),
                    ].divide(const SizedBox(height: 24)),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Container(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(32),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(32),
                        shape: BoxShape.rectangle,
                      ),
                      child: Stack(
                        alignment: const AlignmentDirectional(-1, -1),
                        children: [
                          LayoutBuilder(
                            builder: (context, constraints) {
                              return RadialFbmGradientShaderFill(
                                width: constraints.maxWidth.isFinite
                                    ? constraints.maxWidth
                                    : 200.0,
                                height: 200,
                                params: ShaderParams(values: {
                                  'gradientCenterX': 0.2,
                                  'gradientCenterY': 0.8,
                                  'gradientScale': 2.67,
                                  'gradientOffset': -0.01,
                                  'noiseIntensity': 0.43,
                                  'ditherStrength': 0,
                                  'ditherScale': 0.42,
                                  'animSpeed': 0.42,
                                  'octaves': 8,
                                  'lacunarity': 2.16,
                                  'persistence': 0.34,
                                  'noiseScale': 2.93,
                                  'colorCount': 4,
                                  'softness': 0.82,
                                  'exposure': 1.05,
                                  'contrast': 1.16,
                                  'bumpStrength': 1.6,
                                  'lightDirX': 0.5,
                                  'lightDirY': 0.06,
                                  'lightDirZ': 0.79,
                                  'lightIntensity': 1.06,
                                  'ambient': 0.77,
                                  'specular': 0.78,
                                  'shininess': 101.49,
                                  'metallic': 0.4,
                                  'roughness': 0.4,
                                  'edgeFade': 0.54,
                                  'edgeFadeMode': 0
                                }, colors: {
                                  'color0':
                                      FlutterFlowTheme.of(context).primary,
                                  'color1':
                                      FlutterFlowTheme.of(context).secondary,
                                  'color2':
                                      FlutterFlowTheme.of(context).primaryText,
                                  'color3':
                                      FlutterFlowTheme.of(context).primary,
                                  'color4': Colors.transparent,
                                  'color5': Colors.transparent,
                                  'color6': Colors.transparent,
                                  'color7': Colors.transparent,
                                  'color8': Colors.transparent,
                                  'color9': Colors.transparent
                                }),
                                animationMode: ShaderAnimationMode.continuous,
                                cache: false,
                              );
                            },
                          ),
                          Padding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                24, 40, 24, 40),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.rocket_launch_rounded,
                                  color: FlutterFlowTheme.of(context).onSurface,
                                  size: 48,
                                ),
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text(
                                      'Siap Bergabung?',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .headlineSmall
                                          .override(
                                            font: GoogleFonts.interTight(
                                              fontWeight: FontWeight.w800,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineSmall
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .onSurface,
                                            letterSpacing: 0.0,
                                            fontWeight: FontWeight.w800,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .headlineSmall
                                                    .fontStyle,
                                          ),
                                    ),
                                    Text(
                                      'Jadilah bagian dari komunitas UMKM digital terbesar di Beji Timur sekarang juga.',
                                      textAlign: TextAlign.center,
                                      style: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .override(
                                            font: GoogleFonts.poppins(
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodyMedium
                                                      .fontStyle,
                                            ),
                                            color: FlutterFlowTheme.of(context)
                                                .onSurface80,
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
                                  ].divide(const SizedBox(height: 8)),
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
                                        '__transition_info__': TransitionInfo(
                                          hasTransition: true,
                                          transitionType:
                                              PageTransitionType.rightToLeft,
                                        ),
                                      },
                                    );
                                  },
                                  child: wrapWithModel(
                                    model: _model.buttonModel3,
                                    updateCallback: () => safeSetState(() {}),
                                    child: const ButtonWidget(
                                      content: 'Mulai Sekarang',
                                      icon_present: false,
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
                              ].divide(const SizedBox(height: 24)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).onSurface,
                  shape: BoxShape.rectangle,
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 40, 24, 40),
                  child: Container(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 24,
                              height: 24,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).primary,
                                borderRadius: BorderRadius.circular(6),
                                shape: BoxShape.rectangle,
                              ),
                              alignment: const AlignmentDirectional(0, 0),
                              child: Icon(
                                Icons.help,
                                color: FlutterFlowTheme.of(context).onSurface,
                                size: 14,
                              ),
                            ),
                            Text(
                              'BeTim',
                              style: FlutterFlowTheme.of(context)
                                  .titleMedium
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w800,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleMedium
                                          .fontStyle,
                                    ),
                                    color:
                                        FlutterFlowTheme.of(context).onPrimary,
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
                          style:
                              FlutterFlowTheme.of(context).labelSmall.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .labelSmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).accent3,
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
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.facebook,
                              color: FlutterFlowTheme.of(context).accent3,
                              size: 20,
                            ),
                            Icon(
                              Icons.camera_alt,
                              color: FlutterFlowTheme.of(context).accent3,
                              size: 20,
                            ),
                            Icon(
                              Icons.flutter_dash,
                              color: FlutterFlowTheme.of(context).accent3,
                              size: 20,
                            ),
                          ].divide(const SizedBox(width: 16)),
                        ),
                      ].divide(const SizedBox(height: 24)),
                    ),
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
