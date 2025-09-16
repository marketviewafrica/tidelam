import '/backend/backend.dart';
import '/components/nav_bar_complice_copy/nav_bar_complice_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'notification_complice_widget.dart' show NotificationCompliceWidget;
import 'package:flutter/material.dart';

class NotificationCompliceModel
    extends FlutterFlowModel<NotificationCompliceWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in NotificationComplice widget.
  UsersRecord? partnerUIDShake;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid1;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid2;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid3;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid4;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid5;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid6;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid7;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid8;
  // Stores action output result for [Firestore Query - Query a collection] action in Icon widget.
  UsersRecord? partneruid9;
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
