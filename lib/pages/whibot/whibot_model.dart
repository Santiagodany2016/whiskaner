import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'whibot_widget.dart' show WhibotWidget;
import 'package:flutter/material.dart';

class WhibotModel extends FlutterFlowModel<WhibotWidget> {
  ///  Local state fields for this page.

  List<MessagesRecord> initialMessages = [];
  void addToInitialMessages(MessagesRecord item) => initialMessages.add(item);
  void removeFromInitialMessages(MessagesRecord item) =>
      initialMessages.remove(item);
  void removeAtIndexFromInitialMessages(int index) =>
      initialMessages.removeAt(index);
  void insertAtIndexInInitialMessages(int index, MessagesRecord item) =>
      initialMessages.insert(index, item);
  void updateInitialMessagesAtIndex(
          int index, Function(MessagesRecord) updateFn) =>
      initialMessages[index] = updateFn(initialMessages[index]);

  // Estado para almacenar la respuesta de OpenAI
  String aiResponse = '';

  // Estado para controlar si está cargando
  bool isLoading = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
