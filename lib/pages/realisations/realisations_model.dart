import '/components/nav_bar_coquin_copy/nav_bar_coquin_copy_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'realisations_widget.dart' show RealisationsWidget;
import 'package:flutter/material.dart';

class RealisationsModel extends FlutterFlowModel<RealisationsWidget> {
  ///  Local state fields for this page.

  DateTime? startOfMonth;

  DateTime? startOfNextMonth;

  String? dateFormattee;

  ///  State fields for stateful widgets in this page.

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
