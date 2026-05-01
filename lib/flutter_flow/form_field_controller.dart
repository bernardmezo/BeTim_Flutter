import 'package:flutter/material.dart';

class FormFieldController<T> extends ValueNotifier<T?> {
  FormFieldController(super.value);

  void reset() {
    value = null;
  }
}
