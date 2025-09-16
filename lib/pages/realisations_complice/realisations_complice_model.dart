import '/components/nav_bar_complice_copy/nav_bar_complice_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'realisations_complice_widget.dart' show RealisationsCompliceWidget;
import 'package:flutter/material.dart';

class RealisationsCompliceModel
    extends FlutterFlowModel<RealisationsCompliceWidget> {
  ///  Local state fields for this page.

  DateTime? startOfMonth;

  DateTime? startOfNextMonth;

  String? dateFormattee;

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
