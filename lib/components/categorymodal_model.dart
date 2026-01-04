import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'categorymodal_widget.dart' show CategorymodalWidget;
import 'package:flutter/material.dart';

class CategorymodalModel extends FlutterFlowModel<CategorymodalWidget> {
  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for category widget.
  FocusNode? categoryFocusNode;
  TextEditingController? categoryTextController;
  String? Function(BuildContext, String?)? categoryTextControllerValidator;
  String? _categoryTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for type widget.
  String? typeValue;
  FormFieldController<String>? typeValueController;

  @override
  void initState(BuildContext context) {
    categoryTextControllerValidator = _categoryTextControllerValidator;
  }

  @override
  void dispose() {
    categoryFocusNode?.dispose();
    categoryTextController?.dispose();
  }
}
