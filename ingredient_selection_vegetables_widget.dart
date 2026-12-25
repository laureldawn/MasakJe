import '/components/category_tab3_widget.dart';
import '/components/ingredient_card3_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/index.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'ingredient_selection_vegetables_model.dart';
export 'ingredient_selection_vegetables_model.dart';

/// Design a high-fidelity mobile Ingredient Selection screen for an
/// application called MasakJe, an ingredient- and equipment-aware cooking
/// assistant for budget-conscious Malaysian university students and young
/// adults.
///
/// Create one reusable IngredientSelectionPage with four switchable
/// ingredient categories: Protein, Vegetables, Staples and Seasonings. Show
/// the Protein category as the default view.
///
/// **1. Visual identity**
///
/// Use a warm, friendly, minimalist cooking application aesthetic consistent
/// with the existing MasakJe Login and Home pages.
///
/// Use the following colour palette:
/// - Page background: #FAF9E5
/// - Primary green: #015B26
/// - Golden yellow: #F6BB09
/// - Brown headings: #79520C
/// - Primary text: #203D25
/// - Secondary text: #67675E
/// - White cards: #FFFFFF
/// - Selected ingredient background: #E1EBDD
/// - Active category: #49754D
/// - Inactive category: #E8DFC4
/// - Search and summary background: #E5E5D7
/// - Card border: #D5D5C8
/// - Error and clear action: #C62828
///
/// Use Poppins SemiBold or Bold for headings, Poppins Medium for buttons and
/// Inter for readable body text.
///
/// **2. Header**
///
/// Create a full-width white header with rounded bottom corners of 16 px and
/// a subtle shadow.
///
/// Place a small MasakJe logo on the left, approximately 100 px wide and 32
/// px high. Use an image placeholder that can be replaced with the existing
/// masakje_wordmark.png asset.
///
/// Do not stretch the logo across the header.
///
/// **3. Progress indicator**
///
/// Below the header, create a horizontal three-segment progress indicator.
///
/// The first segment is dark green, while the second and third segments are
/// light beige.
///
/// Below the indicator, place a left-facing back arrow on the left and the
/// text “Step 1 of 3” on the right.
///
/// **4. Page heading**
///
/// Display:
/// - Heading: “Select ingredients”
/// - Description: “Choose ingredients you already have on hand.”
///
/// Use a bold brown heading of approximately 26 px and a readable description
/// of 14 px.
///
/// **5. Search bar**
///
/// Add a full-width rounded search field with a search icon and the
/// placeholder “Search ingredients...”.
///
/// Use a light grey-beige background and a height of approximately 48 px.
///
/// **6. Ingredient categories**
///
/// Create four compact horizontal category tabs:
///
/// Protein | Vegetables | Staples | Seasonings
///
/// The active category uses a muted green background with white text.
/// Inactive categories use a light beige background with dark brown text.
///
/// Allow horizontal scrolling if necessary. Do not allow the labels to
/// overflow.
///
/// **7. Ingredient checklist**
///
/// Display ingredients using a responsive two-column grid of rounded white
/// cards.
///
/// Each card must contain an ingredient name and a checkbox. Make the entire
/// card selectable.
///
/// Unselected cards have a white background and a thin neutral border.
/// Selected cards have a pale green background, green border and checked
/// green checkbox.
///
/// Use a minimum card height of 56 px, rounded corners of 12 px and
/// consistent spacing of 10–12 px between cards.
///
/// Include all of the following ingredients in their respective categories.
///
/// PROTEIN:
/// - Chicken
/// - Eggs
/// - Tofu
/// - Soft tofu
/// - Tempeh
/// - Sausages
/// - Canned sardines
/// - Fish
/// - Beef
///
/// VEGETABLES:
/// - Broccoli
/// - Carrot
/// - Mushrooms
/// - Onion
/// - Red onion
/// - Shallots
/// - Garlic
/// - Ginger
/// - Bok choy
/// - Cabbage
/// - Cucumber
/// - Long beans
/// - Potato
/// - Choy sum
/// - Mustard greens (Sawi)
/// - Spinach
/// - Spring onion
/// - Coriander
/// - Bird's eye chilli
/// - Red chilli
/// - Key lime
///
/// STAPLES:
/// - Rice
/// - Noodles
/// - Pasta
/// - Cornstarch
/// - Mozzarella cheese
/// - Butter
/// - Seaweed crackers
///
/// SEASONINGS:
/// - Light soy sauce
/// - Sweet soy sauce
/// - Oyster sauce
/// - Salt
/// - Sugar
/// - Pepper
/// - White pepper
/// - Cooking oil
/// - Sesame oil
/// - Chilli powder
/// - Chilli paste
/// - Chicken stock cube
/// - Seasoning powder
/// - Tamarind juice
/// - Shrimp paste (Belacan)
/// - Star anise
/// - Fried shallots
///
/// Do not display all four categories simultaneously. Display only the
/// ingredients belonging to the selected category.
///
/// Do not omit ingredients or replace them with generic placeholder names.
///
/// **8. Manual ingredient entry**
///
/// Below the ingredient checklist, include a section labelled “Can't find
/// your ingredient?”
///
/// Add a rounded text field with the placeholder “Enter other ingredient” and
/// a green Add button with a plus icon.
///
/// This allows users to manually enter ingredients that are not listed.
///
/// **9. Selected ingredients summary**
///
/// Create a rounded light grey-beige summary container near the bottom of the
/// screen.
///
/// Include:
/// - Heading: “Selected ingredients (0)”
/// - A red “Clear all” text action on the right
/// - Removable ingredient chips with small X icons
/// - Empty state text: “No ingredients selected yet.”
///
/// The summary should represent selections from all four categories, not just
/// the currently active category.
///
/// **10. Continue button**
///
/// Add a full-width golden yellow button labelled “Continue” with a
/// right-facing arrow.
///
/// Use dark green bold text for accessibility and contrast.
///
/// Set the button height to approximately 54 px and border radius to 12 px.
///
/// The button will navigate to the Equipment Selection Page when configured.
///
/// **11. Layout and usability requirements**
///
/// - Design for a mobile screen approximately 390 px wide.
/// - Use horizontal page padding of 20 px.
/// - Maintain consistent spacing throughout the interface.
/// - Make the ingredient checklist vertically scrollable.
/// - Keep the Continue button accessible near the bottom.
/// - Allow the selected ingredient chips to wrap onto additional lines.
/// - Use large touch targets and readable text.
/// - Allow longer ingredient names to wrap without clipping.
/// - Respect the device safe area.
/// - Do not include a bottom navigation bar on this screen.
/// - Do not add unnecessary illustrations, food photographs, gradients or
/// decorative elements.
/// - Use editable native FlutterFlow widgets and reusable ingredient card
/// components wherever possible.
/// - Avoid generating the entire interface as a single image.
///
/// The intended interaction is that users can select multiple ingredients,
/// switch categories without losing their selections, search for ingredients,
/// manually add ingredients, remove selected ingredients and continue to
/// equipment selection.
///
/// Generate a clean, practical and visually consistent interface that matches
/// the MasakJe brand.
class IngredientSelectionVegetablesWidget extends StatefulWidget {
  const IngredientSelectionVegetablesWidget({super.key});

  static String routeName = 'IngredientSelectionVegetables';
  static String routePath = '/ingredientSelectionVegetables';

  @override
  State<IngredientSelectionVegetablesWidget> createState() =>
      _IngredientSelectionVegetablesWidgetState();
}

class _IngredientSelectionVegetablesWidgetState
    extends State<IngredientSelectionVegetablesWidget> {
  late IngredientSelectionVegetablesModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IngredientSelectionVegetablesModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<FFAppState>();

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Material(
              color: Colors.transparent,
              elevation: 4.0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(16.0),
                  bottomRight: Radius.circular(16.0),
                ),
              ),
              child: Container(
                width: double.infinity,
                height: 80.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(16.0),
                    bottomRight: Radius.circular(16.0),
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
            Expanded(
              flex: 1,
              child: Container(
                child: SingleChildScrollView(
                  primary: false,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(
                        padding: EdgeInsets.all(20.0),
                        child: Container(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          height: 6.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .primary,
                                            borderRadius:
                                                BorderRadius.circular(3.0),
                                            shape: BoxShape.rectangle,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 8.0,
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          height: 6.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                            borderRadius:
                                                BorderRadius.circular(3.0),
                                            shape: BoxShape.rectangle,
                                          ),
                                        ),
                                      ),
                                      Container(
                                        width: 8.0,
                                      ),
                                      Expanded(
                                        flex: 1,
                                        child: Container(
                                          height: 6.0,
                                          decoration: BoxDecoration(
                                            color: FlutterFlowTheme.of(context)
                                                .alternate,
                                            borderRadius:
                                                BorderRadius.circular(3.0),
                                            shape: BoxShape.rectangle,
                                          ),
                                        ),
                                      ),
                                    ].divide(SizedBox(width: 0.0)),
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      InkWell(
                                        splashColor: Colors.transparent,
                                        focusColor: Colors.transparent,
                                        hoverColor: Colors.transparent,
                                        highlightColor: Colors.transparent,
                                        onTap: () async {
                                          context.safePop();
                                        },
                                        child: Icon(
                                          Icons.arrow_back_ios_new_rounded,
                                          color: FlutterFlowTheme.of(context)
                                              .primaryText,
                                          size: 20.0,
                                        ),
                                      ),
                                      Text(
                                        'Step 1 of 3',
                                        style: FlutterFlowTheme.of(context)
                                            .labelMedium
                                            .override(
                                              font: GoogleFonts.inter(
                                                fontWeight:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontWeight,
                                                fontStyle:
                                                    FlutterFlowTheme.of(context)
                                                        .labelMedium
                                                        .fontStyle,
                                              ),
                                              color:
                                                  FlutterFlowTheme.of(context)
                                                      .secondaryText,
                                              letterSpacing: 0.0,
                                              fontWeight:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontWeight,
                                              fontStyle:
                                                  FlutterFlowTheme.of(context)
                                                      .labelMedium
                                                      .fontStyle,
                                              lineHeight: 1.4,
                                            ),
                                      ),
                                      Container(
                                        width: 48.0,
                                        height: 48.0,
                                        child: custom_widgets.MasakJeHomeButton(
                                          width: 48.0,
                                          height: 48.0,
                                        ),
                                      ),
                                    ],
                                  ),
                                ].divide(SizedBox(height: 16.0)),
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment:
                                    (FFMainAxisAlignment.center).flutterValue,
                                crossAxisAlignment:
                                    (FFCrossAxisAlignment.center).flutterValue,
                                textBaseline: TextBaseline.alphabetic,
                                children: [
                                  Text(
                                    'Select ingredients',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.inter(
                                            fontWeight: FontWeight.bold,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .tertiary,
                                          fontSize: 26.0,
                                          letterSpacing: 0.0,
                                          fontWeight: FontWeight.bold,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                  Text(
                                    'Choose ingredients you already have on hand.',
                                    style: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .override(
                                          font: GoogleFonts.poppins(
                                            fontWeight:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontWeight,
                                            fontStyle:
                                                FlutterFlowTheme.of(context)
                                                    .bodyMedium
                                                    .fontStyle,
                                          ),
                                          color: FlutterFlowTheme.of(context)
                                              .secondaryText,
                                          letterSpacing: 0.0,
                                          fontWeight:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontWeight,
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
                                                  .bodyMedium
                                                  .fontStyle,
                                          lineHeight: 1.4,
                                        ),
                                  ),
                                ].divide(SizedBox(height: 4.0)),
                              ),
                              Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    16.0, 0.0, 16.0, 0.0),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: [
                                          Padding(
                                            padding:
                                                EdgeInsetsDirectional.fromSTEB(
                                                    0.0, 16.0, 0.0, 16.0),
                                            child: Container(
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                          IngredientSelectionProteinWidget
                                                              .routeName);
                                                    },
                                                    child: wrapWithModel(
                                                      model: _model
                                                          .categoryTabModel1,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child: CategoryTab3Widget(
                                                        active: false,
                                                        label: 'Protein',
                                                      ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                          IngredientSelectionVegetablesWidget
                                                              .routeName);
                                                    },
                                                    child: wrapWithModel(
                                                      model: _model
                                                          .categoryTabModel2,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child: CategoryTab3Widget(
                                                        active: true,
                                                        label: 'Vegetables',
                                                      ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                          IngredientSelectionStaplesWidget
                                                              .routeName);
                                                    },
                                                    child: wrapWithModel(
                                                      model: _model
                                                          .categoryTabModel3,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child: CategoryTab3Widget(
                                                        active: false,
                                                        label: 'Staples',
                                                      ),
                                                    ),
                                                  ),
                                                  InkWell(
                                                    splashColor:
                                                        Colors.transparent,
                                                    focusColor:
                                                        Colors.transparent,
                                                    hoverColor:
                                                        Colors.transparent,
                                                    highlightColor:
                                                        Colors.transparent,
                                                    onTap: () async {
                                                      context.pushNamed(
                                                          IngredientSelectionSeasoningsWidget
                                                              .routeName);
                                                    },
                                                    child: wrapWithModel(
                                                      model: _model
                                                          .categoryTabModel4,
                                                      updateCallback: () =>
                                                          safeSetState(() {}),
                                                      child: CategoryTab3Widget(
                                                        active: false,
                                                        label: 'Seasonings',
                                                      ),
                                                    ),
                                                  ),
                                                ].divide(SizedBox(width: 4.0)),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsetsDirectional.fromSTEB(
                                          0.0, 0.0, 0.0, 15.0),
                                      child: Container(
                                        child: Padding(
                                          padding: EdgeInsets.all(4.0),
                                          child: Container(
                                            child: Container(
                                              alignment: AlignmentDirectional(
                                                  0.0, 0.0),
                                              child: Text(
                                                'Swipe for more categories',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelSmall
                                                    .override(
                                                      font: GoogleFonts.poppins(
                                                        fontWeight:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontWeight,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelSmall
                                                                .fontStyle,
                                                      ),
                                                      color: Color(0xFFA5A58D),
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontWeight,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelSmall
                                                              .fontStyle,
                                                      lineHeight: 1.4,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GridView(
                                padding: EdgeInsets.zero,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 16.0,
                                  mainAxisSpacing: 16.0,
                                  childAspectRatio: 2.8,
                                ),
                                primary: false,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                children: [
                                  wrapWithModel(
                                    model: _model.ingredientCardModel1,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Broccoli',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel2,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Carrot',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel3,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Mushrooms',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel4,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Onion',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel5,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Red onion',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel6,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Shallots',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel7,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Garlic',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel8,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Ginger',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel9,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Bok choy',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel10,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Cabbage',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel11,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Cucumber',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel12,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Long beans',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel13,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Potato',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel14,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Choy sum',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel15,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Mustard greens (Sawi)',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel16,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Spinach',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel17,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Spring onion',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel18,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Coriander (Cilantro)',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel19,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Bird\'s eye chilli',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel20,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Red chilli',
                                    ),
                                  ),
                                  wrapWithModel(
                                    model: _model.ingredientCardModel21,
                                    updateCallback: () => safeSetState(() {}),
                                    child: IngredientCard3Widget(
                                      selected: false,
                                      name: 'Key lime',
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  color: FlutterFlowTheme.of(context).alternate,
                                  borderRadius: BorderRadius.circular(16.0),
                                  shape: BoxShape.rectangle,
                                ),
                                child: Padding(
                                  padding: EdgeInsets.all(24.0),
                                  child: Container(
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Row(
                                          mainAxisSize: MainAxisSize.max,
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Text(
                                              'Selected Ingredients ${FFAppState().selectedIngredients.length.toString()}',
                                              style: FlutterFlowTheme.of(
                                                      context)
                                                  .labelLarge
                                                  .override(
                                                    font: GoogleFonts.inter(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelLarge
                                                              .fontStyle,
                                                    ),
                                                    color: FlutterFlowTheme.of(
                                                            context)
                                                        .primaryText,
                                                    letterSpacing: 0.0,
                                                    fontWeight: FontWeight.bold,
                                                    fontStyle:
                                                        FlutterFlowTheme.of(
                                                                context)
                                                            .labelLarge
                                                            .fontStyle,
                                                    lineHeight: 1.4,
                                                  ),
                                            ),
                                            InkWell(
                                              splashColor: Colors.transparent,
                                              focusColor: Colors.transparent,
                                              hoverColor: Colors.transparent,
                                              highlightColor:
                                                  Colors.transparent,
                                              onTap: () async {
                                                FFAppState()
                                                    .selectedIngredients = [];
                                                FFAppState().update(() {});
                                              },
                                              child: Text(
                                                'Clear all',
                                                style: FlutterFlowTheme.of(
                                                        context)
                                                    .labelLarge
                                                    .override(
                                                      font: GoogleFonts.inter(
                                                        fontWeight:
                                                            FontWeight.bold,
                                                        fontStyle:
                                                            FlutterFlowTheme.of(
                                                                    context)
                                                                .labelLarge
                                                                .fontStyle,
                                                      ),
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .error,
                                                      letterSpacing: 0.0,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontStyle:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .labelLarge
                                                              .fontStyle,
                                                      lineHeight: 1.4,
                                                    ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        Builder(
                                          builder: (context) {
                                            final ingredient = FFAppState()
                                                .selectedIngredients
                                                .toList();

                                            return Wrap(
                                              spacing: 8.0,
                                              runSpacing: 8.0,
                                              alignment: WrapAlignment.start,
                                              crossAxisAlignment:
                                                  WrapCrossAlignment.start,
                                              direction: Axis.horizontal,
                                              runAlignment: WrapAlignment.start,
                                              verticalDirection:
                                                  VerticalDirection.down,
                                              clipBehavior: Clip.none,
                                              children: List.generate(
                                                  ingredient.length,
                                                  (ingredientIndex) {
                                                final ingredientItem =
                                                    ingredient[ingredientIndex];
                                                return Container(
                                                  height: 34.0,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            8.0),
                                                    border: Border.all(
                                                      color:
                                                          FlutterFlowTheme.of(
                                                                  context)
                                                              .alternate,
                                                      width: 1.0,
                                                    ),
                                                  ),
                                                  alignment:
                                                      AlignmentDirectional(
                                                          0.0, 0.0),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsetsDirectional
                                                            .fromSTEB(12.0, 0.0,
                                                                12.0, 0.0),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        InkWell(
                                                          splashColor: Colors
                                                              .transparent,
                                                          focusColor: Colors
                                                              .transparent,
                                                          hoverColor: Colors
                                                              .transparent,
                                                          highlightColor: Colors
                                                              .transparent,
                                                          onTap: () async {
                                                            FFAppState()
                                                                .removeFromSelectedIngredients(
                                                                    ingredientItem);
                                                            FFAppState()
                                                                .update(() {});
                                                          },
                                                          child: Icon(
                                                            Icons.close_rounded,
                                                            color: FlutterFlowTheme
                                                                    .of(context)
                                                                .primaryText,
                                                            size: 18.0,
                                                          ),
                                                        ),
                                                        Text(
                                                          ingredientItem,
                                                          style: FlutterFlowTheme
                                                                  .of(context)
                                                              .labelMedium
                                                              .override(
                                                                font:
                                                                    GoogleFonts
                                                                        .inter(
                                                                  fontWeight: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontWeight,
                                                                  fontStyle: FlutterFlowTheme.of(
                                                                          context)
                                                                      .labelMedium
                                                                      .fontStyle,
                                                                ),
                                                                color: FlutterFlowTheme.of(
                                                                        context)
                                                                    .primaryText,
                                                                fontSize: 14.0,
                                                                letterSpacing:
                                                                    0.0,
                                                                fontWeight: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontWeight,
                                                                fontStyle: FlutterFlowTheme.of(
                                                                        context)
                                                                    .labelMedium
                                                                    .fontStyle,
                                                                lineHeight: 1.4,
                                                              ),
                                                        ),
                                                      ].divide(
                                                          SizedBox(width: 6.0)),
                                                    ),
                                                  ),
                                                );
                                              }),
                                            );
                                          },
                                        ),
                                      ].divide(SizedBox(height: 16.0)),
                                    ),
                                  ),
                                ),
                              ),
                              FFButtonWidget(
                                onPressed: () async {
                                  context.pushNamed(
                                      EquipmentSelectionWidget.routeName);
                                },
                                text: 'Continue',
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
                                          fontStyle:
                                              FlutterFlowTheme.of(context)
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
                            ].divide(SizedBox(height: 8.0)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              decoration: BoxDecoration(
                color: FlutterFlowTheme.of(context).primaryBackground,
                shape: BoxShape.rectangle,
              ),
              child: Padding(
                padding: EdgeInsets.all(20.0),
                child: Container(
                  child: Container(
                    width: 0.0,
                    height: 0.0,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
