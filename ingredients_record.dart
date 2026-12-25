import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class IngredientsRecord extends FirestoreRecord {
  IngredientsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "defaultUnit" field.
  String? _defaultUnit;
  String get defaultUnit => _defaultUnit ?? '';
  bool hasDefaultUnit() => _defaultUnit != null;

  // "ingredientName" field.
  String? _ingredientName;
  String get ingredientName => _ingredientName ?? '';
  bool hasIngredientName() => _ingredientName != null;

  // "nameBM" field.
  String? _nameBM;
  String get nameBM => _nameBM ?? '';
  bool hasNameBM() => _nameBM != null;

  void _initializeFields() {
    _category = snapshotData['category'] as String?;
    _defaultUnit = snapshotData['defaultUnit'] as String?;
    _ingredientName = snapshotData['ingredientName'] as String?;
    _nameBM = snapshotData['nameBM'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ingredients');

  static Stream<IngredientsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => IngredientsRecord.fromSnapshot(s));

  static Future<IngredientsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => IngredientsRecord.fromSnapshot(s));

  static IngredientsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      IngredientsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static IngredientsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      IngredientsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'IngredientsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is IngredientsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createIngredientsRecordData({
  String? category,
  String? defaultUnit,
  String? ingredientName,
  String? nameBM,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'category': category,
      'defaultUnit': defaultUnit,
      'ingredientName': ingredientName,
      'nameBM': nameBM,
    }.withoutNulls,
  );

  return firestoreData;
}

class IngredientsRecordDocumentEquality implements Equality<IngredientsRecord> {
  const IngredientsRecordDocumentEquality();

  @override
  bool equals(IngredientsRecord? e1, IngredientsRecord? e2) {
    return e1?.category == e2?.category &&
        e1?.defaultUnit == e2?.defaultUnit &&
        e1?.ingredientName == e2?.ingredientName &&
        e1?.nameBM == e2?.nameBM;
  }

  @override
  int hash(IngredientsRecord? e) => const ListEquality()
      .hash([e?.category, e?.defaultUnit, e?.ingredientName, e?.nameBM]);

  @override
  bool isValidKey(Object? o) => o is IngredientsRecord;
}
