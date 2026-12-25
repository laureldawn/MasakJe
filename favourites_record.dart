import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FavouritesRecord extends FirestoreRecord {
  FavouritesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "recipeRef" field.
  DocumentReference? _recipeRef;
  DocumentReference? get recipeRef => _recipeRef;
  bool hasRecipeRef() => _recipeRef != null;

  // "userRef" field.
  DocumentReference? _userRef;
  DocumentReference? get userRef => _userRef;
  bool hasUserRef() => _userRef != null;

  void _initializeFields() {
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _recipeRef = snapshotData['recipeRef'] as DocumentReference?;
    _userRef = snapshotData['userRef'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('favourites');

  static Stream<FavouritesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FavouritesRecord.fromSnapshot(s));

  static Future<FavouritesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FavouritesRecord.fromSnapshot(s));

  static FavouritesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FavouritesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FavouritesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FavouritesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FavouritesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FavouritesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createFavouritesRecordData({
  DateTime? createdAt,
  DocumentReference? recipeRef,
  DocumentReference? userRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'createdAt': createdAt,
      'recipeRef': recipeRef,
      'userRef': userRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class FavouritesRecordDocumentEquality implements Equality<FavouritesRecord> {
  const FavouritesRecordDocumentEquality();

  @override
  bool equals(FavouritesRecord? e1, FavouritesRecord? e2) {
    return e1?.createdAt == e2?.createdAt &&
        e1?.recipeRef == e2?.recipeRef &&
        e1?.userRef == e2?.userRef;
  }

  @override
  int hash(FavouritesRecord? e) =>
      const ListEquality().hash([e?.createdAt, e?.recipeRef, e?.userRef]);

  @override
  bool isValidKey(Object? o) => o is FavouritesRecord;
}
