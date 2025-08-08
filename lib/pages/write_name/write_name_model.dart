import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'write_name_widget.dart' show WriteNameWidget;
import 'package:flutter/material.dart';

class WriteNameModel extends FlutterFlowModel<WriteNameWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for WritName widget.
  FocusNode? writNameFocusNode;
  TextEditingController? writNameTextController;
  String? Function(BuildContext, String?)? writNameTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    writNameFocusNode?.dispose();
    writNameTextController?.dispose();
  }
}
