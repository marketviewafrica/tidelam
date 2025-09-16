import '/components/cadeau_card_exemple/cadeau_card_exemple_widget.dart';
import '/components/nav_bar_coquin_copy/nav_bar_coquin_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cadeaux_widget.dart' show CadeauxWidget;
import 'package:flutter/material.dart';

class CadeauxModel extends FlutterFlowModel<CadeauxWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CadeauCardExemple component.
  late CadeauCardExempleModel cadeauCardExempleModel;
  // Model for NavBarCoquinCopy component.
  late NavBarCoquinCopyModel navBarCoquinCopyModel;

  @override
  void initState(BuildContext context) {
    cadeauCardExempleModel =
        createModel(context, () => CadeauCardExempleModel());
    navBarCoquinCopyModel = createModel(context, () => NavBarCoquinCopyModel());
  }

  @override
  void dispose() {
    cadeauCardExempleModel.dispose();
    navBarCoquinCopyModel.dispose();
  }
}
