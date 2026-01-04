import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CategoryRecord extends FirestoreRecord {
  CategoryRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "added_date" field.
  DateTime? _addedDate;
  DateTime? get addedDate => _addedDate;
  bool hasAddedDate() => _addedDate != null;

  // "added_by" field.
  String? _addedBy;
  String get addedBy => _addedBy ?? '';
  bool hasAddedBy() => _addedBy != null;

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "cat_id" field.
  DocumentReference? _catId;
  DocumentReference? get catId => _catId;
  bool hasCatId() => _catId != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  void _initializeFields() {
    _category = snapshotData['category'] as String?;
    _addedDate = snapshotData['added_date'] as DateTime?;
    _addedBy = snapshotData['added_by'] as String?;
    _uid = snapshotData['uid'] as String?;
    _catId = snapshotData['cat_id'] as DocumentReference?;
    _type = snapshotData['type'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('category');

  static Stream<CategoryRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CategoryRecord.fromSnapshot(s));

  static Future<CategoryRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CategoryRecord.fromSnapshot(s));

  static CategoryRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CategoryRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CategoryRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CategoryRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CategoryRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CategoryRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCategoryRecordData({
  String? category,
  DateTime? addedDate,
  String? addedBy,
  String? uid,
  DocumentReference? catId,
  String? type,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'category': category,
      'added_date': addedDate,
      'added_by': addedBy,
      'uid': uid,
      'cat_id': catId,
      'type': type,
    }.withoutNulls,
  );

  return firestoreData;
}

class CategoryRecordDocumentEquality implements Equality<CategoryRecord> {
  const CategoryRecordDocumentEquality();

  @override
  bool equals(CategoryRecord? e1, CategoryRecord? e2) {
    return e1?.category == e2?.category &&
        e1?.addedDate == e2?.addedDate &&
        e1?.addedBy == e2?.addedBy &&
        e1?.uid == e2?.uid &&
        e1?.catId == e2?.catId &&
        e1?.type == e2?.type;
  }

  @override
  int hash(CategoryRecord? e) => const ListEquality()
      .hash([e?.category, e?.addedDate, e?.addedBy, e?.uid, e?.catId, e?.type]);

  @override
  bool isValidKey(Object? o) => o is CategoryRecord;
}
