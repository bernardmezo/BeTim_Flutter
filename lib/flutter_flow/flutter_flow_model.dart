import 'package:flutter/material.dart';

abstract class FlutterFlowModel<W extends Widget> {
  bool isInitialized = false;
  void initState(BuildContext context) {}
  void dispose() {}
  void maybeDispose() {}

  /// Called when the model is updated.
  VoidCallback _updateCallback = () {};

  void onUpdate() {
    _updateCallback();
  }

  void setUpdateCallback(VoidCallback callback) {
    _updateCallback = callback;
  }
}
