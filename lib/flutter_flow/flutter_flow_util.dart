import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:page_transition/page_transition.dart';
export 'package:page_transition/page_transition.dart';
import 'flutter_flow_model.dart';

export 'flutter_flow_model.dart';

// ─── createModel ───
T createModel<T extends FlutterFlowModel>(
  BuildContext context,
  T Function() defaultBuilder,
) {
  final model = defaultBuilder();
  model.initState(context);
  return model;
}

// ─── safeSetState (mixin-free global version) ───
// This is typically mixed into State, but we provide a global fallback.
void safeSetState(VoidCallback fn) {
  fn();
}

// ─── wrapWithModel ───
Widget wrapWithModel<T extends FlutterFlowModel>({
  required T model,
  required VoidCallback updateCallback,
  required Widget child,
}) {
  model.setUpdateCallback(updateCallback);
  return child;
}

// ─── valueOrDefault ───
T valueOrDefault<T>(T? value, T defaultValue) {
  return value ?? defaultValue;
}

// ─── List<Widget>.divide() extension ───
extension ListDivideExt on List<Widget> {
  List<Widget> divide(Widget separator, {bool includeLast = false}) {
    if (isEmpty) return this;
    final List<Widget> result = [];
    for (int i = 0; i < length; i++) {
      result.add(this[i]);
      if (i < length - 1 || includeLast) {
        result.add(separator);
      }
    }
    return result;
  }

  List<Widget> around(Widget separator) {
    if (isEmpty) return this;
    return [separator, ...divide(separator), separator];
  }

  List<Widget> addToStart(Widget widget) => [widget, ...this];
  List<Widget> addToEnd(Widget widget) => [...this, widget];
}

// ─── TransitionInfo ───
class TransitionInfo {
  final bool hasTransition;
  final PageTransitionType transitionType;
  final Duration duration;
  final Alignment? alignment;

  TransitionInfo({
    this.hasTransition = false,
    this.transitionType = PageTransitionType.fade,
    this.duration = const Duration(milliseconds: 300),
    this.alignment,
  });
}

// ─── Navigation extensions ───
extension GoRouterNavigationExt on BuildContext {
  void pushNamed(
    String routeName, {
    Map<String, String> pathParameters = const {},
    Map<String, String> queryParameters = const {},
    Map<String, dynamic> extra = const {},
  }) {
    GoRouter.of(this).pushNamed(
      routeName,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  void goNamed(
    String routeName, {
    Map<String, String> pathParameters = const {},
    Map<String, String> queryParameters = const {},
    Map<String, dynamic> extra = const {},
  }) {
    GoRouter.of(this).goNamed(
      routeName,
      pathParameters: pathParameters,
      queryParameters: queryParameters,
      extra: extra,
    );
  }

  void safePop() {
    if (canPop()) {
      pop();
    }
  }

  bool canPop() => GoRouter.of(this).canPop();
  void pop() => GoRouter.of(this).pop();
}

// ─── Responsive helpers ───
bool responsiveVisibility({
  required BuildContext context,
  bool phone = true,
  bool tablet = true,
  bool tabletLandscape = true,
  bool desktop = true,
}) {
  final width = MediaQuery.sizeOf(context).width;
  if (width < 479) return phone;
  if (width < 767) return tablet;
  if (width < 991) return tabletLandscape;
  return desktop;
}

// ─── Widget bounding box utility ───
Rect? getWidgetBoundingBox(BuildContext context) {
  try {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return null;
    final offset = renderBox.localToGlobal(Offset.zero);
    return Rect.fromLTWH(
      offset.dx,
      offset.dy,
      renderBox.size.width,
      renderBox.size.height,
    );
  } catch (_) {
    return null;
  }
}
