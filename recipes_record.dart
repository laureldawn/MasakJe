import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecipesRecord extends FirestoreRecord {
  RecipesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "recipeName" field.
  String? _recipeName;
  String get recipeName => _recipeName ?? '';
  bool hasRecipeName() => _recipeName != null;

  // "nameBM" field.
  String? _nameBM;
  String get nameBM => _nameBM ?? '';
  bool hasNameBM() => _nameBM != null;

  // "servings" field.
  int? _servings;
  int get servings => _servings ?? 0;
  bool hasServings() => _servings != null;

  // "prepTime" field.
  int? _prepTime;
  int get prepTime => _prepTime ?? 0;
  bool hasPrepTime() => _prepTime != null;

  // "cookTime" field.
  int? _cookTime;
  int get cookTime => _cookTime ?? 0;
  bool hasCookTime() => _cookTime != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "Ingredients" field.
  List<IngredientsStruct>? _ingredients;
  List<IngredientsStruct> get ingredients => _ingredients ?? const [];
  bool hasIngredients() => _ingredients != null;

  // "Instructions" field.
  List<InstructionsStruct>? _instructions;
  List<InstructionsStruct> get instructions => _instructions ?? const [];
  bool hasInstructions() => _instructions != null;

  // "AlternativeIngredients" field.
  List<AlternativeIngredientsStruct>? _alternativeIngredients;
  List<AlternativeIngredientsStruct> get alternativeIngredients =>
      _alternativeIngredients ?? const [];
  bool hasAlternativeIngredients() => _alternativeIngredients != null;

  // "equiment" field.
  List<String>? _equiment;
  List<String> get equiment => _equiment ?? const [];
  bool hasEquiment() => _equiment != null;

  void _initializeFields() {
    _recipeName = snapshotData['recipeName'] as String?;
    _nameBM = snapshotData['nameBM'] as String?;
    _servings = castToType<int>(snapshotData['servings']);
    _prepTime = castToType<int>(snapshotData['prepTime']);
    _cookTime = castToType<int>(snapshotData['cookTime']);
    _category = snapshotData['category'] as String?;
    _ingredients = getStructList(
      snapshotData['Ingredients'],
      IngredientsStruct.fromMap,
    );
    _instructions = getStructList(
      snapshotData['Instructions'],
      InstructionsStruct.fromMap,
    );
    _alternativeIngredients = getStructList(
      snapshotData['AlternativeIngredients'],
      AlternativeIngredientsStruct.fromMap,
    );
    _equiment = getDataList(snapshotData['equiment']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('recipes');

  static Stream<RecipesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RecipesRecord.fromSnapshot(s));

  static Future<RecipesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RecipesRecord.fromSnapshot(s));

  static RecipesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RecipesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RecipesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RecipesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RecipesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RecipesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createRecipesRecordData({
  String? recipeName,
  String? nameBM,
  int? servings,
  int? prepTime,
  int? cookTime,
  String? category,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'recipeName': recipeName,
      'nameBM': nameBM,
      'servings': servings,
      'prepTime': prepTime,
      'cookTime': cookTime,
      'category': category,
    }.withoutNulls,
  );

  return firestoreData;
}

class RecipesRecordDocumentEquality implements Equality<RecipesRecord> {
  const RecipesRecordDocumentEquality();

  @override
  bool equals(RecipesRecord? e1, RecipesRecord? e2) {
    const listEquality = ListEquality();
    return e1?.recipeName == e2?.recipeName &&
        e1?.nameBM == e2?.nameBM &&
        e1?.servings == e2?.servings &&
        e1?.prepTime == e2?.prepTime &&
        e1?.cookTime == e2?.cookTime &&
        e1?.category == e2?.category &&
        listEquality.equals(e1?.ingredients, e2?.ingredients) &&
        listEquality.equals(e1?.instructions, e2?.instructions) &&
        listEquality.equals(
            e1?.alternativeIngredients, e2?.alternativeIngredients) &&
        listEquality.equals(e1?.equiment, e2?.equiment);
  }

  @override
  int hash(RecipesRecord? e) => const ListEquality().hash([
        e?.recipeName,
        e?.nameBM,
        e?.servings,
        e?.prepTime,
        e?.cookTime,
        e?.category,
        const ListEquality().hash(e?.ingredients),
        const ListEquality().hash(e?.instructions),
        const ListEquality().hash(e?.alternativeIngredients),
        const ListEquality().hash(e?.equiment)
      ]);

  @override
  bool isValidKey(Object? o) => o is RecipesRecord;
}
