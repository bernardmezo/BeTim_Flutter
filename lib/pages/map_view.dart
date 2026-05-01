import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:maplibre_gl/maplibre_gl.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import 'businessdetail.dart';

class MapViewWidget extends StatefulWidget {
  const MapViewWidget({super.key});

  @override
  State<MapViewWidget> createState() => _MapViewWidgetState();
}

class _MapViewWidgetState extends State<MapViewWidget> {
  MapLibreMapController? _controller;
  final Map<String, int> _symbolToUmkmId = <String, int>{};

  void _onSymbolTapped(Symbol symbol) {
    final umkmId = _symbolToUmkmId[symbol.id];
    if (umkmId == null || !mounted) {
      return;
    }
    context.pushNamed(
      BusinessDetailWidget.routeName,
      queryParameters: {'id': umkmId.toString()},
    );
  }

  Future<void> _renderSymbols(AppProvider provider) async {
    final controller = _controller;
    if (controller == null) {
      return;
    }

    await controller.clearSymbols();
    _symbolToUmkmId.clear();
    for (final umkm in provider.umkms) {
      final symbol = await controller.addSymbol(
        SymbolOptions(
          geometry: LatLng(umkm.latitude, umkm.longitude),
          iconImage: 'marker-15',
          iconSize: 1.6,
          textField: umkm.name,
          textOffset: const Offset(0, 1.5),
          textSize: 11,
        ),
      );
      _symbolToUmkmId[symbol.id] = umkm.id;
    }
  }

  @override
  void dispose() {
    _controller?.onSymbolTapped.remove(_onSymbolTapped);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AppProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('Peta UMKM'),
          ),
          body: MapLibreMap(
            styleString: 'https://demotiles.maplibre.org/style.json',
            initialCameraPosition: const CameraPosition(
              target: LatLng(-6.3705, 106.8270),
              zoom: 13.8,
            ),
            onMapCreated: (controller) {
              _controller = controller;
              controller.onSymbolTapped.add(_onSymbolTapped);
              _renderSymbols(provider);
            },
            onStyleLoadedCallback: () {
              _renderSymbols(provider);
            },
            onMapClick: (_, __) {},
          ),
          floatingActionButton: FloatingActionButton.extended(
            onPressed: () async {
              await provider.refresh();
              if (!context.mounted) {
                return;
              }
              await _renderSymbols(provider);
            },
            icon: const Icon(Icons.refresh),
            label: const Text('Muat Ulang'),
          ),
        );
      },
    );
  }
}
