import '/components/explication_cadeaux/explication_cadeaux_widget.dart';
import '/components/explication_coeurs/explication_coeurs_widget.dart';
import '/components/nav_bar_complice_copy/nav_bar_complice_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'home_page_complice_widget.dart' show HomePageCompliceWidget;
import 'package:flutter/material.dart';

class HomePageCompliceModel extends FlutterFlowModel<HomePageCompliceWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for ExplicationCoeurs component.
  late ExplicationCoeursModel explicationCoeursModel;
  // Model for ExplicationCadeaux component.
  late ExplicationCadeauxModel explicationCadeauxModel;
  // Model for NavBarCompliceCopy component.
  late NavBarCompliceCopyModel navBarCompliceCopyModel;

  @override
  void initState(BuildContext context) {
    explicationCoeursModel =
        createModel(context, () => ExplicationCoeursModel());
    explicationCadeauxModel =
        createModel(context, () => ExplicationCadeauxModel());
    navBarCompliceCopyModel =
        createModel(context, () => NavBarCompliceCopyModel());
  }

  @override
  void dispose() {
    explicationCoeursModel.dispose();
    explicationCadeauxModel.dispose();
    navBarCompliceCopyModel.dispose();
  }
}
