import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import 'create_transaction_widget.dart' show CreateTransactionWidget;
import 'package:flutter/material.dart';

class CreateTransactionModel extends FlutterFlowModel<CreateTransactionWidget> {
  ///  Local state fields for this component.

  DateTime? dateField;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  // State field(s) for title widget.
  FocusNode? titleFocusNode;
  TextEditingController? titleTextController;
  String? Function(BuildContext, String?)? titleTextControllerValidator;
  String? _titleTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for plus widget.
  FocusNode? plusFocusNode;
  TextEditingController? plusTextController;
  String? Function(BuildContext, String?)? plusTextControllerValidator;
  String? _plusTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for minus widget.
  FocusNode? minusFocusNode;
  TextEditingController? minusTextController;
  String? Function(BuildContext, String?)? minusTextControllerValidator;
  String? _minusTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return 'Field is required';
    }

    return null;
  }

  // State field(s) for category widget.
  String? categoryValue;
  FormFieldController<String>? categoryValueController;
  // State field(s) for sub_category widget.
  String? subCategoryValue;
  FormFieldController<String>? subCategoryValueController;
  DateTime? datePicked;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;
  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  CategoryRecord? categoryType;

  @override
  void initState(BuildContext context) {
    titleTextControllerValidator = _titleTextControllerValidator;
    plusTextControllerValidator = _plusTextControllerValidator;
    minusTextControllerValidator = _minusTextControllerValidator;
  }

  @override
  void dispose() {
    titleFocusNode?.dispose();
    titleTextController?.dispose();

    plusFocusNode?.dispose();
    plusTextController?.dispose();

    minusFocusNode?.dispose();
    minusTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
