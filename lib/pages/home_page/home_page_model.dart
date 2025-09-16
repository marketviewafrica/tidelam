import '/components/explication_cadeaux/explication_cadeaux_widget.dart';
import '/components/explication_coeurs/explication_coeurs_widget.dart';
import '/components/nav_bar_coquin_copy/nav_bar_coquin_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'home_page_widget.dart' show HomePageWidget;
import 'package:flutter/material.dart';

class HomePageModel extends FlutterFlowModel<HomePageWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ExplicationCoeurs component.
  late ExplicationCoeursModel explicationCoeursModel;
  // Model for ExplicationCadeaux component.
  late ExplicationCadeauxModel explicationCadeauxModel;
  // Model for NavBarCoquinCopy component.
  late NavBarCoquinCopyModel navBarCoquinCopyModel;

  @override
  void initState(BuildContext context) {
    explicationCoeursModel =
        createModel(context, () => ExplicationCoeursModel());
    explicationCadeauxModel =
        createModel(context, () => ExplicationCadeauxModel());
    navBarCoquinCopyModel = createModel(context, () => NavBarCoquinCopyModel());
  }

  @override
  void dispose() {
    explicationCoeursModel.dispose();
    explicationCadeauxModel.dispose();
    navBarCoquinCopyModel.dispose();
  }
}
