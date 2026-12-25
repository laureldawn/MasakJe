import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CookingHistoryRecord extends FirestoreRecord {
  CookingHistoryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "recipeName" field.
  String? _recipeName;
  String get recipeName => _recipeName ?? '';
  bool hasRecipeName() => _recipeName != null;

  // "recipeImage" field.
  String? _recipeImage;
  String get recipeImage => _recipeImage ?? '';
  bool hasRecipeImage() => _recipeImage != null;

  // "completedAt" field.
  DateTime? _completedAt;
  DateTime? get completedAt => _completedAt;
  bool hasCompletedAt() => _completedAt != null;

  // "duration" field.
  int? _duration;
  int get duration => _duration ?? 0;
  bool hasDuration() => _duration != null;

  // "recipeRef" field.
  DocumentReference? _recipeRef;
  DocumentReference? get recipeRef => _recipeRef;
  bool hasRecipeRef() => _recipeRef != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  void _initializeFields() {
    _recipeName = snapshotData['recipeName'] as String?;
    _recipeImage = snapshotData['recipeImage'] as String?;
    _completedAt = snapshotData['completedAt'] as DateTime?;
    _duration = castToType<int>(snapshotData['duration']);
    _recipeRef = snapshotData['recipeRef'] as DocumentReference?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('cooking_history');

  static Stream<CookingHistoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CookingHistoryRecord.fromSnapshot(s));

  static Future<CookingHistoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CookingHistoryRecord.fromSnapshot(s));

  static CookingHistoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CookingHistoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CookingHistoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CookingHistoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CookingHistoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CookingHistoryRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCookingHistoryRecordData({
  String? recipeName,
  String? recipeImage,
  DateTime? completedAt,
  int? duration,
  DocumentReference? recipeRef,
  DocumentReference? userRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'recipeName': recipeName,
      'recipeImage': recipeImage,
      'completedAt': completedAt,
      'duration': duration,
      'recipeRef': recipeRef,
      'userRef': userRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class CookingHistoryRecordDocumentEquality
    implements Equality<CookingHistoryRecord> {
  const CookingHistoryRecordDocumentEquality();

  @override
  bool equals(CookingHistoryRecord? e1, CookingHistoryRecord? e2) {
    return e1?.recipeName == e2?.recipeName &&
        e1?.recipeImage == e2?.recipeImage &&
        e1?.completedAt == e2?.completedAt &&
        e1?.duration == e2?.duration &&
        e1?.recipeRef == e2?.recipeRef &&
        e1?.userRef == e2?.userRef;
  }

  @override
  int hash(CookingHistoryRecord? e) => const ListEquality().hash([
        e?.recipeName,
        e?.recipeImage,
        e?.completedAt,
        e?.duration,
        e?.recipeRef,
        e?.userRef
      ]);

  @override
  bool isValidKey(Object? o) => o is CookingHistoryRecord;
}
