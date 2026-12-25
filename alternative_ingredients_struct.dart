// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AlternativeIngredientsStruct extends FFFirebaseStruct {
  AlternativeIngredientsStruct({
    String? alternativeIngredient,
    String? originalIngredient,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _alternativeIngredient = alternativeIngredient,
        _originalIngredient = originalIngredient,
        super(firestoreUtilData);

  // "alternativeIngredient" field.
  String? _alternativeIngredient;
  String get alternativeIngredient => _alternativeIngredient ?? '';
  set alternativeIngredient(String? val) => _alternativeIngredient = val;

  bool hasAlternativeIngredient() => _alternativeIngredient != null;

  // "originalIngredient" field.
  String? _originalIngredient;
  String get originalIngredient => _originalIngredient ?? '';
  set originalIngredient(String? val) => _originalIngredient = val;

  bool hasOriginalIngredient() => _originalIngredient != null;

  static AlternativeIngredientsStruct fromMap(Map<String, dynamic> data) =>
      AlternativeIngredientsStruct(
        alternativeIngredient: data['alternativeIngredient'] as String?,
        originalIngredient: data['originalIngredient'] as String?,
      );

  static AlternativeIngredientsStruct? maybeFromMap(dynamic data) => data is Map
      ? AlternativeIngredientsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'alternativeIngredient': _alternativeIngredient,
        'originalIngredient': _originalIngredient,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'alternativeIngredient': serializeParam(
          _alternativeIngredient,
          ParamType.String,
        ),
        'originalIngredient': serializeParam(
          _originalIngredient,
          ParamType.String,
        ),
      }.withoutNulls;

  static AlternativeIngredientsStruct fromSerializableMap(
          Map<String, dynamic> data) =>
      AlternativeIngredientsStruct(
        alternativeIngredient: deserializeParam(
          data['alternativeIngredient'],
          ParamType.String,
          false,
        ),
        originalIngredient: deserializeParam(
          data['originalIngredient'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'AlternativeIngredientsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is AlternativeIngredientsStruct &&
        alternativeIngredient == other.alternativeIngredient &&
        originalIngredient == other.originalIngredient;
  }

  @override
  int get hashCode =>
      const ListEquality().hash([alternativeIngredient, originalIngredient]);
}

AlternativeIngredientsStruct createAlternativeIngredientsStruct({
  String? alternativeIngredient,
  String? originalIngredient,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    AlternativeIngredientsStruct(
      alternativeIngredient: alternativeIngredient,
      originalIngredient: originalIngredient,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

AlternativeIngredientsStruct? updateAlternativeIngredientsStruct(
  AlternativeIngredientsStruct? alternativeIngredients, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    alternativeIngredients
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addAlternativeIngredientsStructData(
  Map<String, dynamic> firestoreData,
  AlternativeIngredientsStruct? alternativeIngredients,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (alternativeIngredients == null) {
    return;
  }
  if (alternativeIngredients.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields = !forFieldValue &&
      alternativeIngredients.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final alternativeIngredientsData = getAlternativeIngredientsFirestoreData(
      alternativeIngredients, forFieldValue);
  final nestedData =
      alternativeIngredientsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields =
      alternativeIngredients.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getAlternativeIngredientsFirestoreData(
  AlternativeIngredientsStruct? alternativeIngredients, [
  bool forFieldValue = false,
]) {
  if (alternativeIngredients == null) {
    return {};
  }
  final firestoreData = mapToFirestore(alternativeIngredients.toMap());

  // Add any Firestore field values
  mapToFirestore(alternativeIngredients.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getAlternativeIngredientsListFirestoreData(
  List<AlternativeIngredientsStruct>? alternativeIngredientss,
) =>
    alternativeIngredientss
        ?.map((e) => getAlternativeIngredientsFirestoreData(e, true))
        .toList() ??
    [];
