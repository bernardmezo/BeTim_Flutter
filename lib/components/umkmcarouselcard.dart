import '/components/button.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'umkm_carousel_card_model.dart';
export 'umkm_carousel_card_model.dart';

class UmkmCarouselCardWidget extends StatefulWidget {
  const UmkmCarouselCardWidget({
    super.key,
    this.cat_bg,
    String? category,
    String? img_desc,
    String? name,
    String? rating,
  })  : category = category ?? 'MAKANAN',
        img_desc = img_desc ??
            'https://dimg.dreamflow.cloud/v1/image/indonesian%20meatball%20soup%20bakso%20bowl',
        name = name ?? 'Bakso Pak Budi',
        rating = rating ?? '4.8';

  final Color? cat_bg;
  final String category;
  final String img_desc;
  final String name;
  final String rating;

  @override
  State<UmkmCarouselCardWidget> createState() => _UmkmCarouselCardWidgetState();
}

class _UmkmCarouselCardWidgetState extends State<UmkmCarouselCardWidget> {
  late UmkmCarouselCardModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => UmkmCarouselCardModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(0, 0, 16, 0),
      child: Container(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(40),
          child: Container(
            width: 340,
            decoration: BoxDecoration(
              color: FlutterFlowTheme.of(context).secondaryBackground,
              borderRadius: BorderRadius.circular(40),
              shape: BoxShape.rectangle,
              border: Border.all(
                color: Colors.transparent,
                width: 1,
              ),
            ),
            child: Stack(
              alignment: const AlignmentDirectional(-1, -1),
              children: [
                CachedNetworkImage(
                  fadeInDuration: const Duration(milliseconds: 0),
                  fadeOutDuration: const Duration(milliseconds: 0),
                  imageUrl: valueOrDefault<String>(
                    widget.img_desc,
                    'https://dimg.dreamflow.cloud/v1/image/indonesian%20meatball%20soup%20bakso%20bowl',
                  ),
                  height: 400,
                  fit: BoxFit.cover,
                  alignment: const Alignment(0, 0),
                ),
                Align(
                  alignment: const AlignmentDirectional(0, 1),
                  child: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Color(0xCC000000), Colors.transparent],
                        stops: [0, 0.6],
                        begin: AlignmentDirectional(0, 1),
                        end: AlignmentDirectional(0, -1),
                      ),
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
                                color: valueOrDefault<Color>(
                                  widget.cat_bg,
                                  FlutterFlowTheme.of(context).primary,
                                ),
                                borderRadius: BorderRadius.circular(9999),
                                shape: BoxShape.rectangle,
                              ),
                              child: Padding(
                                padding: const EdgeInsetsDirectional.fromSTEB(
                                    16, 4, 16, 4),
                                child: Container(
                                  child: Text(
                                    valueOrDefault<String>(
                                      widget.category,
                                      'MAKANAN',
                                    ),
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
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .labelSmall
                                                  .fontStyle,
                                          lineHeight: 1.1,
                                        ),
                                  ),
                                ),
                              ),
                            ),
                            Text(
                              valueOrDefault<String>(
                                widget.name,
                                'Bakso Pak Budi',
                              ),
                              style: FlutterFlowTheme.of(context)
                                  .titleLarge
                                  .override(
                                    font: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w800,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .titleLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w800,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleLarge
                                        .fontStyle,
                                    lineHeight: 1.3,
                                  ),
                            ),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  color: FlutterFlowTheme.of(context).tertiary,
                                  size: 18,
                                ),
                                Text(
                                  '${widget.rating} (100+ Reviews)',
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
                              ].divide(const SizedBox(width: 4)),
                            ),
                            wrapWithModel(
                              model: _model.buttonModel,
                              updateCallback: () => safeSetState(() {}),
                              child: ButtonWidget(
                                content: 'Lihat Toko',
                                icon: Icon(
                                  Icons.arrow_forward_rounded,
                                  color: FlutterFlowTheme.of(context).onPrimary,
                                  size: 16,
                                ),
                                icon_present: true,
                                icon_end_present: false,
                                on_tap: 'navigate:BusinessDetail',
                                variant: 'primary',
                                size: 'medium',
                                full_width: false,
                                loading: false,
                                disabled: false,
                              ),
                            ),
                          ].divide(const SizedBox(height: 8)),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
