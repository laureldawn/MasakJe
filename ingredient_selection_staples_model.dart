import '/components/category_tab3_widget.dart';
import '/components/ingredient_card3_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'ingredient_selection_staples_widget.dart'
    show IngredientSelectionStaplesWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class IngredientSelectionStaplesModel
    extends FlutterFlowModel<IngredientSelectionStaplesWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for CategoryTab.
  late CategoryTab3Model categoryTabModel1;
  // Model for CategoryTab.
  late CategoryTab3Model categoryTabModel2;
  // Model for CategoryTab.
  late CategoryTab3Model categoryTabModel3;
  // Model for CategoryTab.
  late CategoryTab3Model categoryTabModel4;
  // Model for IngredientCard.
  late IngredientCard3Model ingredientCardModel1;
  // Model for IngredientCard.
  late IngredientCard3Model ingredientCardModel2;
  // Model for IngredientCard.
  late IngredientCard3Model ingredientCardModel3;
  // Model for IngredientCard.
  late IngredientCard3Model ingredientCardModel4;
  // Model for IngredientCard.
  late IngredientCard3Model ingredientCardModel5;
  // Model for IngredientCard.
  late IngredientCard3Model ingredientCardModel6;
  // Model for IngredientCard.
  late IngredientCard3Model ingredientCardModel7;

  @override
  void initState(BuildContext context) {
    categoryTabModel1 = createModel(context, () => CategoryTab3Model());
    categoryTabModel2 = createModel(context, () => CategoryTab3Model());
    categoryTabModel3 = createModel(context, () => CategoryTab3Model());
    categoryTabModel4 = createModel(context, () => CategoryTab3Model());
    ingredientCardModel1 = createModel(context, () => IngredientCard3Model());
    ingredientCardModel2 = createModel(context, () => IngredientCard3Model());
    ingredientCardModel3 = createModel(context, () => IngredientCard3Model());
    ingredientCardModel4 = createModel(context, () => IngredientCard3Model());
    ingredientCardModel5 = createModel(context, () => IngredientCard3Model());
    ingredientCardModel6 = createModel(context, () => IngredientCard3Model());
    ingredientCardModel7 = createModel(context, () => IngredientCard3Model());
  }

  @override
  void dispose() {
    categoryTabModel1.dispose();
    categoryTabModel2.dispose();
    categoryTabModel3.dispose();
    categoryTabModel4.dispose();
    ingredientCardModel1.dispose();
    ingredientCardModel2.dispose();
    ingredientCardModel3.dispose();
    ingredientCardModel4.dispose();
    ingredientCardModel5.dispose();
    ingredientCardModel6.dispose();
    ingredientCardModel7.dispose();
  }
}
