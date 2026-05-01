import '/flutter_flow/flutter_flow_widgets.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'policy_section_model.dart';
export 'policy_section_model.dart';

class PolicySectionWidget extends StatefulWidget {
  const PolicySectionWidget({
    super.key,
    String? body,
    this.icon,
    String? title,
  })  : body = body ??
            'Kami mengumpulkan informasi yang Anda berikan secara langsung saat mendaftar, seperti nama, alamat email, nomor telepon, dan detail usaha UMKM Anda. Kami juga mengumpulkan data lokasi untuk mempermudah pencarian toko terdekat.',
        title = title ?? 'Informasi yang Dikumpulkan';

  final String body;
  final Widget? icon;
  final String title;

  @override
  State<PolicySectionWidget> createState() => _PolicySectionWidgetState();
}

class _PolicySectionWidgetState extends State<PolicySectionWidget> {
  late PolicySectionModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => PolicySectionModel());

    WidgetsBinding.instance.addPostFrameCallback((_) => safeSetState(() {}));
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primary10,
                borderRadius: BorderRadius.circular(8),
                shape: BoxShape.rectangle,
              ),
              alignment: const AlignmentDirectional(0, 0),
              child: widget.icon!,
            ),
            Text(
              valueOrDefault<String>(
                widget.title,
                'Informasi yang Dikumpulkan',
              ),
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    font: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    ),
                    color: FlutterFlowTheme.of(context).primaryText,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).titleMedium.fontStyle,
                    lineHeight: 1.4,
                  ),
            ),
          ].divide(const SizedBox(width: 8)),
        ),
        Container(
          child: Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(40, 0, 0, 0),
            child: Container(
              child: Text(
                valueOrDefault<String>(
                  widget.body,
                  'Kami mengumpulkan informasi yang Anda berikan secara langsung saat mendaftar, seperti nama, alamat email, nomor telepon, dan detail usaha UMKM Anda. Kami juga mengumpulkan data lokasi untuk mempermudah pencarian toko terdekat.',
                ),
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      font: GoogleFonts.poppins(
                        fontWeight:
                            FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                        fontStyle:
                            FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      ),
                      color: FlutterFlowTheme.of(context).secondaryText,
                      letterSpacing: 0.0,
                      fontWeight:
                          FlutterFlowTheme.of(context).bodyMedium.fontWeight,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                      lineHeight: 1.6,
                    ),
              ),
            ),
          ),
        ),
      ].divide(const SizedBox(height: 16)),
    );
  }
}
