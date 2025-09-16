import '/components/nav_bar_complice_copy/nav_bar_complice_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'cadeaux_complice_widget.dart' show CadeauxCompliceWidget;
import 'package:flutter/material.dart';

class CadeauxCompliceModel extends FlutterFlowModel<CadeauxCompliceWidget> {
  ///  State fields for stateful widgets in this page.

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
