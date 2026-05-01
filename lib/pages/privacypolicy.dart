import '/components/button.dart';
import '/components/navitem.dart';
import '/components/policysection.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_palette/material_palette.dart';

export 'privacy_policy_model.dart';

class PrivacyPolicyWidget extends StatefulWidget {
  const PrivacyPolicyWidget({super.key});

  static String routeName = 'PrivacyPolicy';
  static String routePath = '/privacyPolicy';

  @override
  State<PrivacyPolicyWidget> createState() => _PrivacyPolicyWidgetState();
}

class _PrivacyPolicyWidgetState extends State<PrivacyPolicyWidget> {
  late PrivacyPolicyModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PrivacyPolicyModel());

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
              SizedBox(
                height: 220,
                child: Stack(
                  alignment: const AlignmentDirectional(-1, -1),
                  children: [
                    LayoutBuilder(
                      builder: (context, constraints) {
                        return RadialFbmGradientShaderFill(
                          width: constraints.maxWidth.isFinite
                              ? constraints.maxWidth
                              : 200.0,
                          height: constraints.maxHeight.isFinite
                              ? constraints.maxHeight
                              : 200.0,
                          params: ShaderParams(values: {
                            'gradientCenterX': 0.2,
                            'gradientCenterY': 0.3,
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
                            'color0': FlutterFlowTheme.of(context)
                                .primary
                                .withValues(alpha: 0.2),
                            'color1':
                                FlutterFlowTheme.of(context).primaryBackground,
                            'color2': Color(0x1AFACC15),
                            'color3':
                                FlutterFlowTheme.of(context).primaryBackground,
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
                    Align(
                      alignment: const AlignmentDirectional(0, 0),
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              width: 64,
                              height: 64,
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.circular(20),
                                shape: BoxShape.rectangle,
                              ),
                              alignment: const AlignmentDirectional(0, 0),
                              child: Icon(
                                Icons.help,
                                color: FlutterFlowTheme.of(context).primary,
                                size: 32,
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  'Kebijakan Privasi',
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
                                            .primaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w800,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .headlineSmall
                                            .fontStyle,
                                      ),
                                ),
                                Text(
                                  'Terakhir diperbarui: 24 Mei 2024',
                                  style: FlutterFlowTheme.of(context)
                                      .labelSmall
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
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
                              ].divide(const SizedBox(height: 4)),
                            ),
                          ].divide(const SizedBox(height: 16)),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 0, 32),
                child: Container(
                  child: Container(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Container(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Text(
                              'Privasi Anda adalah prioritas kami. BeTim berkomitmen untuk melindungi data pribadi pengguna dan mitra UMKM kami di Beji Timur.',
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
                                    color: FlutterFlowTheme.of(context)
                                        .primaryText,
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
                            wrapWithModel(
                              model: _model.policySectionModel1,
                              updateCallback: () => safeSetState(() {}),
                              child: PolicySectionWidget(
                                body:
                                    'Kami mengumpulkan informasi yang Anda berikan secara langsung saat mendaftar, seperti nama, alamat email, nomor telepon, dan detail usaha UMKM Anda. Kami juga mengumpulkan data lokasi untuk mempermudah pencarian toko terdekat.',
                                icon: Icon(
                                  Icons.info_rounded,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 18,
                                ),
                                title: 'Informasi yang Dikumpulkan',
                              ),
                            ),
                            wrapWithModel(
                              model: _model.policySectionModel2,
                              updateCallback: () => safeSetState(() {}),
                              child: PolicySectionWidget(
                                body:
                                    'Data yang dikumpulkan digunakan untuk mengelola akun Anda, memverifikasi profil UMKM, meningkatkan layanan pencarian, serta mengirimkan notifikasi terkait pembaruan platform atau promo lokal yang relevan.',
                                icon: Icon(
                                  Icons.help,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 18,
                                ),
                                title: 'Penggunaan Informasi',
                              ),
                            ),
                            wrapWithModel(
                              model: _model.policySectionModel3,
                              updateCallback: () => safeSetState(() {}),
                              child: PolicySectionWidget(
                                body:
                                    'Kami tidak menjual data pribadi Anda kepada pihak ketiga. Informasi publik UMKM (nama toko, alamat, foto) akan ditampilkan di direktori agar dapat diakses oleh calon pelanggan sesuai fungsi utama platform BeTim.',
                                icon: Icon(
                                  Icons.share_rounded,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 18,
                                ),
                                title: 'Pembagian Informasi',
                              ),
                            ),
                            wrapWithModel(
                              model: _model.policySectionModel4,
                              updateCallback: () => safeSetState(() {}),
                              child: PolicySectionWidget(
                                body:
                                    'BeTim menerapkan standar keamanan industri untuk melindungi informasi Anda dari akses tidak sah, perubahan, atau penghancuran. Data sensitif dienkripsi selama transmisi menggunakan teknologi SSL.',
                                icon: Icon(
                                  Icons.lock_rounded,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 18,
                                ),
                                title: 'Keamanan Data',
                              ),
                            ),
                            wrapWithModel(
                              model: _model.policySectionModel5,
                              updateCallback: () => safeSetState(() {}),
                              child: PolicySectionWidget(
                                body:
                                    'Kami dapat memperbarui kebijakan ini sewaktu-waktu. Perubahan signifikan akan diberitahukan melalui email atau notifikasi di aplikasi. Kami menyarankan Anda untuk meninjau halaman ini secara berkala.',
                                icon: Icon(
                                  Icons.refresh_rounded,
                                  color: FlutterFlowTheme.of(context).primary,
                                  size: 18,
                                ),
                                title: 'Perubahan Kebijakan',
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context)
                                    .secondaryBackground,
                                borderRadius: BorderRadius.circular(24),
                                shape: BoxShape.rectangle,
                                border: Border.all(
                                  color: FlutterFlowTheme.of(context).primary20,
                                  width: 1,
                                ),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(24),
                                child: Container(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Text(
                                        'Punya Pertanyaan?',
                                        style: FlutterFlowTheme.of(context)
                                            .titleMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .titleMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .titleMedium
                                                      .fontStyle,
                                              lineHeight: 1.4,
                                            ),
                                      ),
                                      Text(
                                        'Hubungi tim bantuan kami jika ada hal yang kurang jelas mengenai privasi Anda.',
                                        textAlign: TextAlign.center,
                                        style: FlutterFlowTheme.of(context)
                                            .bodySmall
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .bodySmall
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .bodySmall
                                                      .fontStyle,
                                              lineHeight: 1.4,
                                            ),
                                      ),
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          context.pushNamed(
                                            AboutBeTimWidget.routeName,
                                            extra: <String, dynamic>{
                                              '__transition_info__':
                                                  TransitionInfo(
                                                hasTransition: true,
                                                transitionType:
                                                    PageTransitionType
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
                                            content: 'Hubungi Kami',
                                            icon: Icon(
                                              Icons.mail_rounded,
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .primaryText,
                                              size: 16,
                                            ),
                                            icon_present: true,
                                            icon_end_present: false,
                                            on_tap: 'navigate:UMKMRegistration',
                                            variant: 'outline',
                                            size: 'medium',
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
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Navigasi Cepat',
                                  style: FlutterFlowTheme.of(context)
                                      .labelLarge
                                      .override(
                                        font: GoogleFonts.poppins(
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelLarge
                                                  .fontStyle,
                                        ),
                                        color: FlutterFlowTheme.of(context)
                                            .secondaryText,
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.bold,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .labelLarge
                                            .fontStyle,
                                        lineHeight: 1.2,
                                      ),
                                ),
                                InkWell(
                                  splashColor: Colors.transparent,
                                  focusColor: Colors.transparent,
                                  hoverColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () async {
                                    context.pushNamed(
                                      AboutBeTimWidget.routeName,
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
                                    model: _model.navItemModel1,
                                    updateCallback: () => safeSetState(() {}),
                                    child: NavItemWidget(
                                      icon: Icon(
                                        Icons.info_outline_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        size: 20,
                                      ),
                                      label: 'Tentang BeTim',
                                      target: 'AboutBeTim',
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
                                      FeaturedCarouselMarqueeWidget.routeName,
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
                                    model: _model.navItemModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child: NavItemWidget(
                                      icon: Icon(
                                        Icons.store_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        size: 20,
                                      ),
                                      label: 'Cari UMKM',
                                      target: 'StoreDirectory',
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
                                    model: _model.navItemModel3,
                                    updateCallback: () => safeSetState(() {}),
                                    child: NavItemWidget(
                                      icon: Icon(
                                        Icons.rocket_launch_rounded,
                                        color: FlutterFlowTheme.of(context)
                                            .primary,
                                        size: 20,
                                      ),
                                      label: 'Daftarkan Usaha',
                                      target: 'UMKMRegistration',
                                    ),
                                  ),
                                ),
                              ].divide(const SizedBox(height: 8)),
                            ),
                          ].divide(const SizedBox(height: 32)),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: FlutterFlowTheme.of(context).onSurface,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(40),
                    topRight: Radius.circular(40),
                  ),
                  shape: BoxShape.rectangle,
                ),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(24, 32, 24, 32),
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
                              decoration: BoxDecoration(
                                color: FlutterFlowTheme.of(context).primary20,
                                borderRadius: BorderRadius.circular(12),
                                shape: BoxShape.rectangle,
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Container(
                                  child: Icon(
                                    Icons.help,
                                    color:
                                        FlutterFlowTheme.of(context).onPrimary,
                                    size: 20,
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              'BeTim',
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w800,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).primary,
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                    lineHeight: 1.3,
                                  ),
                            ),
                          ].divide(const SizedBox(width: 8)),
                        ),
                        Text(
                          'Direktori UMKM Modern Indonesia yang memberdayakan ekonomi lokal di Beji Timur.',
                          textAlign: TextAlign.center,
                          style:
                              FlutterFlowTheme.of(context).bodySmall.override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodySmall
                                          .fontStyle,
                                    ),
                                    color: FlutterFlowTheme.of(context).accent3,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodySmall
                                        .fontStyle,
                                    lineHeight: 1.4,
                                  ),
                        ),
                        const Divider(
                          height: 16,
                          thickness: 1,
                          indent: 0,
                          endIndent: 0,
                          color: Color(0xFF1E293B),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.max,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              '© 2026 BeTim.',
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
                                    color: const Color(0xFF64748B),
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
                            Icon(
                              Icons.favorite_rounded,
                              color: FlutterFlowTheme.of(context).error,
                              size: 14,
                            ),
                            Text(
                              'Made in Depok',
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
                                    color: const Color(0xFF64748B),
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
