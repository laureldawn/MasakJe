import '/components/cooking_timer_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/index.dart';
import 'fried_rice_step4_widget.dart' show FriedRiceStep4Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class FriedRiceStep4Model extends FlutterFlowModel<FriedRiceStep4Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for CookingTimer component.
  late CookingTimerModel cookingTimerModel;
  // Stores action output result for [Custom Action - saveCookingHistory] action in Button widget.
  bool? historySaved;

  @override
  void initState(BuildContext context) {
    cookingTimerModel = createModel(context, () => CookingTimerModel());
  }

  @override
  void dispose() {
    cookingTimerModel.dispose();
  }
}
