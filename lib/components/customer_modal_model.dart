import '/flutter_flow/flutter_flow_util.dart';
import 'customer_modal_widget.dart' show CustomerModalWidget;
import 'package:flutter/material.dart';

class CustomerModalModel extends FlutterFlowModel<CustomerModalWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for customer widget.
  FocusNode? customerFocusNode;
  TextEditingController? customerTextController;
  String? Function(BuildContext, String?)? customerTextControllerValidator;
  // State field(s) for description widget.
  FocusNode? descriptionFocusNode;
  TextEditingController? descriptionTextController;
  String? Function(BuildContext, String?)? descriptionTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    customerFocusNode?.dispose();
    customerTextController?.dispose();

    descriptionFocusNode?.dispose();
    descriptionTextController?.dispose();
  }
}
