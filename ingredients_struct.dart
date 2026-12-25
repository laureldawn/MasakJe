// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IngredientsStruct extends FFFirebaseStruct {
  IngredientsStruct({
    String? ingredientName,
    int? quantity,
    String? unit,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _ingredientName = ingredientName,
        _quantity = quantity,
        _unit = unit,
        super(firestoreUtilData);

  // "ingredientName" field.
  String? _ingredientName;
  String get ingredientName => _ingredientName ?? '';
  set ingredientName(String? val) => _ingredientName = val;

  bool hasIngredientName() => _ingredientName != null;

  // "quantity" field.
  int? _quantity;
  int get quantity => _quantity ?? 0;
  set quantity(int? val) => _quantity = val;

  void incrementQuantity(int amount) => quantity = quantity + amount;

  bool hasQuantity() => _quantity != null;

  // "unit" field.
  String? _unit;
  String get unit => _unit ?? '';
  set unit(String? val) => _unit = val;

  bool hasUnit() => _unit != null;

  static IngredientsStruct fromMap(Map<String, dynamic> data) =>
      IngredientsStruct(
        ingredientName: data['ingredientName'] as String?,
        quantity: castToType<int>(data['quantity']),
        unit: data['unit'] as String?,
      );

  static IngredientsStruct? maybeFromMap(dynamic data) => data is Map
      ? IngredientsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'ingredientName': _ingredientName,
        'quantity': _quantity,
        'unit': _unit,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ingredientName': serializeParam(
          _ingredientName,
          ParamType.String,
        ),
        'quantity': serializeParam(
          _quantity,
          ParamType.int,
        ),
        'unit': serializeParam(
          _unit,
          ParamType.String,
        ),
      }.withoutNulls;

  static IngredientsStruct fromSerializableMap(Map<String, dynamic> data) =>
      IngredientsStruct(
        ingredientName: deserializeParam(
          data['ingredientName'],
          ParamType.String,
          false,
        ),
        quantity: deserializeParam(
          data['quantity'],
          ParamType.int,
          false,
        ),
        unit: deserializeParam(
          data['unit'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'IngredientsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is IngredientsStruct &&
        ingredientName == other.ingredientName &&
        quantity == other.quantity &&
        unit == other.unit;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([ingredientName, quantity, unit]);
}

IngredientsStruct createIngredientsStruct({
  String? ingredientName,
  int? quantity,
  String? unit,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    IngredientsStruct(
      ingredientName: ingredientName,
      quantity: quantity,
      unit: unit,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

IngredientsStruct? updateIngredientsStruct(
  IngredientsStruct? ingredients, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    ingredients
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addIngredientsStructData(
  Map<String, dynamic> firestoreData,
  IngredientsStruct? ingredients,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (ingredients == null) {
    return;
  }
  if (ingredients.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && ingredients.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final ingredientsData =
      getIngredientsFirestoreData(ingredients, forFieldValue);
  final nestedData =
      ingredientsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = ingredients.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getIngredientsFirestoreData(
  IngredientsStruct? ingredients, [
  bool forFieldValue = false,
]) {
  if (ingredients == null) {
    return {};
  }
  final firestoreData = mapToFirestore(ingredients.toMap());

  // Add any Firestore field values
  mapToFirestore(ingredients.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getIngredientsListFirestoreData(
  List<IngredientsStruct>? ingredientss,
) =>
    ingredientss?.map((e) => getIngredientsFirestoreData(e, true)).toList() ??
    [];
