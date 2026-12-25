import '/components/cooking_timer_widget.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/index.dart';
import 'fried_egg_in_soy_sauce_step2_widget.dart'
    show FriedEggInSoySauceStep2Widget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/percent_indicator.dart';
import 'package:provider/provider.dart';

class FriedEggInSoySauceStep2Model
    extends FlutterFlowModel<FriedEggInSoySauceStep2Widget> {
  ///  State fields for stateful widgets in this page.

  // Model for CookingTimer component.
  late CookingTimerModel cookingTimerModel;

  @override
  void initState(BuildContext context) {
    cookingTimerModel = createModel(context, () => CookingTimerModel());
  }

  @override
  void dispose() {
    cookingTimerModel.dispose();
  }
}
