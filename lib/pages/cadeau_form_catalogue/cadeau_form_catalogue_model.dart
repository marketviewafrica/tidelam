import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'cadeau_form_catalogue_widget.dart' show CadeauFormCatalogueWidget;
import 'package:flutter/material.dart';

class CadeauFormCatalogueModel
    extends FlutterFlowModel<CadeauFormCatalogueWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for nomDuCadeau_Field widget.
  FocusNode? nomDuCadeauFieldFocusNode;
  TextEditingController? nomDuCadeauFieldTextController;
  String? Function(BuildContext, String?)?
      nomDuCadeauFieldTextControllerValidator;
  // State field(s) for description_Field widget.
  FocusNode? descriptionFieldFocusNode;
  TextEditingController? descriptionFieldTextController;
  String? Function(BuildContext, String?)?
      descriptionFieldTextControllerValidator;
  // State field(s) for coeurs_Field widget.
  FocusNode? coeursFieldFocusNode;
  TextEditingController? coeursFieldTextController;
  String? Function(BuildContext, String?)? coeursFieldTextControllerValidator;
  String? _coeursFieldTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '💖 Nombre de cœurs à préciser';
    }

    if (!RegExp('final regex = RegExp(r\'^[1-9][0-9]*\$\');').hasMatch(val)) {
      return 'Saisir un nombre supérieur à 1.';
    }
    return null;
  }

  // State field(s) for type_Field widget.
  FormFieldController<String>? typeFieldValueController;
  // State field(s) for nombreParMois_Field widget.
  int? nombreParMoisFieldValue;
  // State field(s) for Switch widget.
  bool? switchValue;
  // Stores action output result for [Firestore Query - Query a collection] action in btn_ValiderCadeau widget.
  UsersRecord? partnerUid;

  @override
  void initState(BuildContext context) {
    coeursFieldTextControllerValidator = _coeursFieldTextControllerValidator;
  }

  @override
  void dispose() {
    nomDuCadeauFieldFocusNode?.dispose();
    nomDuCadeauFieldTextController?.dispose();

    descriptionFieldFocusNode?.dispose();
    descriptionFieldTextController?.dispose();

    coeursFieldFocusNode?.dispose();
    coeursFieldTextController?.dispose();
  }

  /// Additional helper methods.
  String? get typeFieldValue => typeFieldValueController?.value;
}
