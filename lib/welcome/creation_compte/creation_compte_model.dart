import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'creation_compte_widget.dart' show CreationCompteWidget;
import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

class CreationCompteModel extends FlutterFlowModel<CreationCompteWidget> {
  ///  Local state fields for this page.

  UsersRecord? queryCoquin;

  ///  State fields for stateful widgets in this page.

  // State field(s) for prenom_Create widget.
  FocusNode? prenomCreateFocusNode;
  TextEditingController? prenomCreateTextController;
  String? Function(BuildContext, String?)? prenomCreateTextControllerValidator;
  // State field(s) for genre widget.
  FormFieldController<List<String>>? genreValueController;
  String? get genreValue => genreValueController?.value?.firstOrNull;
  set genreValue(String? val) =>
      genreValueController?.value = val != null ? [val] : [];
  // State field(s) for emailAddress_Create widget.
  FocusNode? emailAddressCreateFocusNode;
  TextEditingController? emailAddressCreateTextController;
  String? Function(BuildContext, String?)?
      emailAddressCreateTextControllerValidator;
  // State field(s) for password_Create widget.
  FocusNode? passwordCreateFocusNode;
  TextEditingController? passwordCreateTextController;
  late bool passwordCreateVisibility;
  String? Function(BuildContext, String?)?
      passwordCreateTextControllerValidator;
  // State field(s) for password_CreateConfirm widget.
  FocusNode? passwordCreateConfirmFocusNode;
  TextEditingController? passwordCreateConfirmTextController;
  late bool passwordCreateConfirmVisibility;
  String? Function(BuildContext, String?)?
      passwordCreateConfirmTextControllerValidator;
  // Stores action output result for [Backend Call - API (SendEmail)] action in creerCompteCoquin widget.
  ApiCallResponse? apiResult0rrCopy;
  // Stores action output result for [Firestore Query - Query a collection] action in creerCompteComplice widget.
  UsersRecord? queryCoquinResult;
  // Stores action output result for [Firestore Query - Query a collection] action in creerCompteComplice widget.
  UsersRecord? partnerUid;

  @override
  void initState(BuildContext context) {
    passwordCreateVisibility = false;
    passwordCreateConfirmVisibility = false;
  }

  @override
  void dispose() {
    prenomCreateFocusNode?.dispose();
    prenomCreateTextController?.dispose();

    emailAddressCreateFocusNode?.dispose();
    emailAddressCreateTextController?.dispose();

    passwordCreateFocusNode?.dispose();
    passwordCreateTextController?.dispose();

    passwordCreateConfirmFocusNode?.dispose();
    passwordCreateConfirmTextController?.dispose();
  }
}
