import '/components/ingredient_item_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'recipe_details_sardine_egg_model.dart';
export 'recipe_details_sardine_egg_model.dart';

/// Create a single mobile Recipe Details page for MasakJe, a cooking
/// assistant for Malaysian university students.
///
/// Use the existing MasakJe design style:
/// - Cream background (#FAF9E5).
/// - White rounded header with a small logo image placeholder on the left.
/// - Back arrow below the header.
/// - Dark brown headings (#79520C).
/// - Dark green text (#203D25).
/// - Rounded white cards.
///
/// Display the following:
/// - Large recipe image placeholder with rounded corners.
/// - Recipe title: Fried eggs in soy sauce.
/// - Cooking time: 10 mins.
/// - Equipment: Stove.
/// - Heart icon for saving favourites.
/// - Section heading: Ingredients and measurements.
/// - Ingredient list with names on the left and quantities on the right.
/// - A full-width golden yellow (#F6BB09) Start cooking button with rounded
/// corners and a subtle shadow.
///
/// Use editable Image, Text, Container, Row, Column and Button widgets. Allow
/// vertical scrolling.
///
/// Do not add bottom navigation, ratings, reviews, serving adjustments or
/// unnecessary features.
///
/// Generate one complete mobile page with one valid root.
class RecipeDetailsSardineEggWidget extends StatefulWidget {
  const RecipeDetailsSardineEggWidget({super.key});

  static String routeName = 'RecipeDetailsSardineEgg';
  static String routePath = '/recipeDetailsSardineEgg';

  @override
  State<RecipeDetailsSardineEggWidget> createState() =>
      _RecipeDetailsSardineEggWidgetState();
}

class _RecipeDetailsSardineEggWidgetState
    extends State<RecipeDetailsSardineEggWidget> {
  late RecipeDetailsSardineEggModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => RecipeDetailsSardineEggModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SingleChildScrollView(
          primary: false,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Material(
                color: Colors.transparent,
                elevation: 4.0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24.0),
                    bottomRight: Radius.circular(24.0),
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  height: 80.0,
                  decoration: BoxDecoration(
                    color: FlutterFlowTheme.of(context).secondaryBackground,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24.0),
                      bottomRight: Radius.circular(24.0),
                    ),
                    shape: BoxShape.rectangle,
                  ),
                  child: Padding(
                    padding:
                        EdgeInsetsDirectional.fromSTEB(24.0, 16.0, 24.0, 16.0),
                    child: Container(
                      child: Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                20.0, 0.0, 0.0, 0.0),
                            child: Image.asset(
                              'assets/images/masakje_wordmark.png',
                              width: 75.0,
                              height: 30.0,
                              fit: BoxFit.contain,
                              alignment: Alignment(0.0, 0.0),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsetsDirectional.fromSTEB(24.0, 5.0, 24.0, 20.0),
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        mainAxisSize: MainAxisSize.max,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FlutterFlowIconButton(
                            borderRadius: 9999.0,
                            buttonSize: 40.0,
                            fillColor: FlutterFlowTheme.of(context)
                                .secondaryBackground,
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: FlutterFlowTheme.of(context).tertiary,
                              size: 20.0,
                            ),
                            onPressed: () async {
                              context.safePop();
                            },
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color:
                              FlutterFlowTheme.of(context).secondaryBackground,
                          borderRadius: BorderRadius.circular(24.0),
                          shape: BoxShape.rectangle,
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(24.0),
                          child: Container(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment:
                                      (FFCrossAxisAlignment.center)
                                          .flutterValue,
                                  textBaseline: TextBaseline.alphabetic,
                                  children: [
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        'Sardine & Egg',
                                        maxLines: 2,
                                        style: FlutterFlowTheme.of(context)
                                            .headlineMedium
                                            .override(
                                              font: GoogleFonts.poppins(
                                                fontWeight: FontWeight.bold,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .headlineMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .tertiary,
                                              letterSpacing: 0.0,
                                              fontWeight: FontWeight.bold,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .headlineMedium
                                                      .fontStyle,
                                              lineHeight: 1.4,
                                            ),
                                      ),
                                    ),
                                    Container(
                                      width: 44.0,
                                      height: 44.0,
                                      child: custom_widgets.FavouriteHeart(
                                        width: 44.0,
                                        height: 44.0,
                                        recipeName: '\tSardine & Egg',
                                      ),
                                    ),
                                  ],
                                ),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(15.0),
                                  child: Image.asset(
                                    'assets/images/sardine_and_egg.jpg',
                                    height: 200.0,
                                    fit: BoxFit.cover,
                                    alignment: Alignment(0.0, 0.0),
                                  ),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.max,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.schedule_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 18.0,
                                        ),
                                        Text(
                                          '20 mins',
                                          style: FlutterFlowTheme.of(context)
                                              .labelLarge
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontStyle,
                                                lineHeight: 1.4,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 4.0)),
                                    ),
                                    Row(
                                      mainAxisSize: MainAxisSize.max,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.kitchen_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 18.0,
                                        ),
                                        Text(
                                          'Stove',
                                          style: FlutterFlowTheme.of(context)
                                              .labelLarge
                                              .override(
                                                font: GoogleFonts.poppins(
                                                  fontWeight:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontWeight,
                                                  fontStyle:
                                                      FlutterFlowTheme.of(
                                                              context)
                                                          .labelLarge
                                                          .fontStyle,
                                                ),
                                                color:
                                                    FlutterFlowTheme.of(context)
                                                        .primaryText,
                                                letterSpacing: 0.0,
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelLarge
                                                        .fontStyle,
                                                lineHeight: 1.4,
                                              ),
                                        ),
                                      ].divide(SizedBox(width: 4.0)),
                                    ),
                                  ].divide(SizedBox(width: 24.0)),
                                ),
                              ].divide(SizedBox(height: 16.0)),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 8.0, 0.0, 0.0),
                        child: SingleChildScrollView(
                          primary: false,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    4.0, 0.0, 4.0, 0.0),
                                child: Container(
                                  child: Text(
                                    'Ingredients and measurements',
                                    style: FlutterFlowTheme.of(context)
                                        .titleMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .titleMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .tertiary,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .titleMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  wrapWithModel(
                                    model: _model.ingredientItemModel1,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Sardines (tinned)',
                                      qty: '1 tin',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Shallot',
                                      qty: '1',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel3,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Garlic',
                                      qty: '2 cloves',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel4,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Water',
                                      qty: '1/2 cup',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel5,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Sweet Soy Sauce',
                                      qty: '1/2 tbsp',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel6,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Eggs',
                                      qty: '4',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel7,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Small Chilli',
                                      qty: '3',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel8,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Key Lime',
                                      qty: '1',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel9,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Salt',
                                      qty: 'As needed',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel10,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Sugar',
                                      qty: 'As needed',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel11,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Cilantro',
                                      qty: 'As needed',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientItemModel12,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientItemWidget(
                                      name: 'Cooking Oil',
                                      qty: 'As needed',
                                    ),
                                  ),
                                ],
                              ),
                            ].divide(SizedBox(height: 16.0)),
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            0.0, 20.0, 0.0, 30.0),
                        child: FFButtonWidget(
                          onPressed: () async {
                            context.pushNamed(SardineEggStep1Widget.routeName);
                          },
                          text: 'Start Cooking',
                          options: FFButtonOptions(
                            width: double.infinity,
                            height: 52.0,
                            padding: EdgeInsetsDirectional.fromSTEB(
                                16.0, 0.0, 16.0, 0.0),
                            iconPadding: EdgeInsetsDirectional.fromSTEB(
                                0.0, 0.0, 0.0, 0.0),
                            color: FlutterFlowTheme.of(context).secondary,
                            textStyle: FlutterFlowTheme.of(context)
                                .titleSmall
                                .override(
                                  font: GoogleFonts.poppins(
                                    fontWeight: FontWeight.w600,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .titleSmall
                                        .fontStyle,
                                  ),
                                  color: Colors.white,
                                  fontSize: 16.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .titleSmall
                                      .fontStyle,
                                ),
                            elevation: 4.0,
                            borderRadius: BorderRadius.circular(12.0),
                          ),
                        ),
                      ),
                      Container(
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              16.0, 0.0, 16.0, 0.0),
                          child: Container(
                            child: Container(
                              width: 0.0,
                              height: 0.0,
                            ),
                          ),
                        ),
                      ),
                    ].divide(SizedBox(height: 2.0)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
