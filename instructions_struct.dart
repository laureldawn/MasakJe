// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InstructionsStruct extends FFFirebaseStruct {
  InstructionsStruct({
    int? step,
    String? description,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _step = step,
        _description = description,
        super(firestoreUtilData);

  // "step" field.
  int? _step;
  int get step => _step ?? 0;
  set step(int? val) => _step = val;

  void incrementStep(int amount) => step = step + amount;

  bool hasStep() => _step != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  set description(String? val) => _description = val;

  bool hasDescription() => _description != null;

  static InstructionsStruct fromMap(Map<String, dynamic> data) =>
      InstructionsStruct(
        step: castToType<int>(data['step']),
        description: data['description'] as String?,
      );

  static InstructionsStruct? maybeFromMap(dynamic data) => data is Map
      ? InstructionsStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'step': _step,
        'description': _description,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'step': serializeParam(
          _step,
          ParamType.int,
        ),
        'description': serializeParam(
          _description,
          ParamType.String,
        ),
      }.withoutNulls;

  static InstructionsStruct fromSerializableMap(Map<String, dynamic> data) =>
      InstructionsStruct(
        step: deserializeParam(
          data['step'],
          ParamType.int,
          false,
        ),
        description: deserializeParam(
          data['description'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'InstructionsStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is InstructionsStruct &&
        step == other.step &&
        description == other.description;
  }

  @override
  int get hashCode => const ListEquality().hash([step, description]);
}

InstructionsStruct createInstructionsStruct({
  int? step,
  String? description,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    InstructionsStruct(
      step: step,
      description: description,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

InstructionsStruct? updateInstructionsStruct(
  InstructionsStruct? instructions, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    instructions
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addInstructionsStructData(
  Map<String, dynamic> firestoreData,
  InstructionsStruct? instructions,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (instructions == null) {
    return;
  }
  if (instructions.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && instructions.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final instructionsData =
      getInstructionsFirestoreData(instructions, forFieldValue);
  final nestedData =
      instructionsData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = instructions.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getInstructionsFirestoreData(
  InstructionsStruct? instructions, [
  bool forFieldValue = false,
]) {
  if (instructions == null) {
    return {};
  }
  final firestoreData = mapToFirestore(instructions.toMap());

  // Add any Firestore field values
  mapToFirestore(instructions.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getInstructionsListFirestoreData(
  List<InstructionsStruct>? instructionss,
) =>
    instructionss?.map((e) => getInstructionsFirestoreData(e, true)).toList() ??
    [];
