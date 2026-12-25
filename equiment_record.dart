import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EquimentRecord extends FirestoreRecord {
  EquimentRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "equipmentName" field.
  String? _equipmentName;
  String get equipmentName => _equipmentName ?? '';
  bool hasEquipmentName() => _equipmentName != null;

  void _initializeFields() {
    _description = snapshotData['description'] as String?;
    _equipmentName = snapshotData['equipmentName'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('equiment');

  static Stream<EquimentRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EquimentRecord.fromSnapshot(s));

  static Future<EquimentRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EquimentRecord.fromSnapshot(s));

  static EquimentRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EquimentRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EquimentRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EquimentRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EquimentRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EquimentRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createEquimentRecordData({
  String? description,
  String? equipmentName,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'description': description,
      'equipmentName': equipmentName,
    }.withoutNulls,
  );

  return firestoreData;
}

class EquimentRecordDocumentEquality implements Equality<EquimentRecord> {
  const EquimentRecordDocumentEquality();

  @override
  bool equals(EquimentRecord? e1, EquimentRecord? e2) {
    return e1?.description == e2?.description &&
        e1?.equipmentName == e2?.equipmentName;
  }

  @override
  int hash(EquimentRecord? e) =>
      const ListEquality().hash([e?.description, e?.equipmentName]);

  @override
  bool isValidKey(Object? o) => o is EquimentRecord;
}
