import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'help_me_write_copy_widget.dart' show HelpMeWriteCopyWidget;
import 'package:flutter/material.dart';

class HelpMeWriteCopyModel extends FlutterFlowModel<HelpMeWriteCopyWidget> {
  ///  Local state fields for this page.

  String? conversationID;

  String? iAResponseUpdate;

  String? titleIAupdate;

  String? intensiteFiltre;

  String? typeFiltre;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;
  int get tabBarPreviousIndex =>
      tabBarController != null ? tabBarController!.previousIndex : 0;

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [AI Agent - Send Message to IA Cadeaux] action in Button widget.
  String? iAResponse;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tabBarController?.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
