import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'ajout_realisation_sheet_copy_widget.dart'
    show AjoutRealisationSheetCopyWidget;
import 'package:flutter/material.dart';

class AjoutRealisationSheetCopyModel
    extends FlutterFlowModel<AjoutRealisationSheetCopyWidget> {
  ///  Local state fields for this component.

  CadeauxRecord? selectedCadeau;

  String? selectedDate;

  ///  State fields for stateful widgets in this component.

  final formKey = GlobalKey<FormState>();
  DateTime? datePicked;
  // Stores action output result for [Firestore Query - Query a collection] action in validationRealisation widget.
  UsersRecord? partnerUid;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
