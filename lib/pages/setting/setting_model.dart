import '/backend/backend.dart';
import '/components/nav_bar_coquin_copy/nav_bar_coquin_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'setting_widget.dart' show SettingWidget;
import 'package:flutter/material.dart';

class SettingModel extends FlutterFlowModel<SettingWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Button widget.
  UsersRecord? queryPartnerUID;
  // Model for NavBarCoquinCopy component.
  late NavBarCoquinCopyModel navBarCoquinCopyModel;

  @override
  void initState(BuildContext context) {
    navBarCoquinCopyModel = createModel(context, () => NavBarCoquinCopyModel());
  }

  @override
  void dispose() {
    navBarCoquinCopyModel.dispose();
  }
}
