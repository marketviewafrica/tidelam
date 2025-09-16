import '/backend/backend.dart';
import '/components/nav_bar_complice_copy/nav_bar_complice_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'setting_complice_widget.dart' show SettingCompliceWidget;
import 'package:flutter/material.dart';

class SettingCompliceModel extends FlutterFlowModel<SettingCompliceWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? queryPartnerUID;
  // Model for NavBarCompliceCopy component.
  late NavBarCompliceCopyModel navBarCompliceCopyModel;

  @override
  void initState(BuildContext context) {
    navBarCompliceCopyModel =
        createModel(context, () => NavBarCompliceCopyModel());
  }

  @override
  void dispose() {
    navBarCompliceCopyModel.dispose();
  }
}
