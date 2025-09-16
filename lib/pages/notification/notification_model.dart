import '/backend/backend.dart';
import '/components/nav_bar_coquin_copy/nav_bar_coquin_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'notification_widget.dart' show NotificationWidget;
import 'package:flutter/material.dart';

class NotificationModel extends FlutterFlowModel<NotificationWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Firestore Query - Query a collection] action in Notification widget.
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
