import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class FinanceRecord extends FirestoreRecord {
  FinanceRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "added_date" field.
  DateTime? _addedDate;
  DateTime? get addedDate => _addedDate;
  bool hasAddedDate() => _addedDate != null;

  // "added_by" field.
  String? _addedBy;
  String get addedBy => _addedBy ?? '';
  bool hasAddedBy() => _addedBy != null;

  // "uid" field.
  DocumentReference? _uid;
  DocumentReference? get uid => _uid;
  bool hasUid() => _uid != null;

  // "added_by_uid" field.
  DocumentReference? _addedByUid;
  DocumentReference? get addedByUid => _addedByUid;
  bool hasAddedByUid() => _addedByUid != null;

  // "category" field.
  String? _category;
  String get category => _category ?? '';
  bool hasCategory() => _category != null;

  // "sub_category" field.
  String? _subCategory;
  String get subCategory => _subCategory ?? '';
  bool hasSubCategory() => _subCategory != null;

  // "type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "plus" field.
  int? _plus;
  int get plus => _plus ?? 0;
  bool hasPlus() => _plus != null;

  // "minus" field.
  int? _minus;
  int get minus => _minus ?? 0;
  bool hasMinus() => _minus != null;

  // "added_month" field.
  String? _addedMonth;
  String get addedMonth => _addedMonth ?? '';
  bool hasAddedMonth() => _addedMonth != null;

  // "date_code" field.
  String? _dateCode;
  String get dateCode => _dateCode ?? '';
  bool hasDateCode() => _dateCode != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  void _initializeFields() {
    _title = snapshotData['title'] as String?;
    _description = snapshotData['description'] as String?;
    _addedDate = snapshotData['added_date'] as DateTime?;
    _addedBy = snapshotData['added_by'] as String?;
    _uid = snapshotData['uid'] as DocumentReference?;
    _addedByUid = snapshotData['added_by_uid'] as DocumentReference?;
    _category = snapshotData['category'] as String?;
    _subCategory = snapshotData['sub_category'] as String?;
    _type = snapshotData['type'] as String?;
    _plus = castToType<int>(snapshotData['plus']);
    _minus = castToType<int>(snapshotData['minus']);
    _addedMonth = snapshotData['added_month'] as String?;
    _dateCode = snapshotData['date_code'] as String?;
    _date = snapshotData['date'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('finance');

  static Stream<FinanceRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => FinanceRecord.fromSnapshot(s));

  static Future<FinanceRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => FinanceRecord.fromSnapshot(s));

  static FinanceRecord fromSnapshot(DocumentSnapshot snapshot) =>
      FinanceRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static FinanceRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      FinanceRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'FinanceRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is FinanceRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createFinanceRecordData({
  String? title,
  String? description,
  DateTime? addedDate,
  String? addedBy,
  DocumentReference? uid,
  DocumentReference? addedByUid,
  String? category,
  String? subCategory,
  String? type,
  int? plus,
  int? minus,
  String? addedMonth,
  String? dateCode,
  DateTime? date,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'title': title,
      'description': description,
      'added_date': addedDate,
      'added_by': addedBy,
      'uid': uid,
      'added_by_uid': addedByUid,
      'category': category,
      'sub_category': subCategory,
      'type': type,
      'plus': plus,
      'minus': minus,
      'added_month': addedMonth,
      'date_code': dateCode,
      'date': date,
    }.withoutNulls,
  );

  return firestoreData;
}

class FinanceRecordDocumentEquality implements Equality<FinanceRecord> {
  const FinanceRecordDocumentEquality();

  @override
  bool equals(FinanceRecord? e1, FinanceRecord? e2) {
    return e1?.title == e2?.title &&
        e1?.description == e2?.description &&
        e1?.addedDate == e2?.addedDate &&
        e1?.addedBy == e2?.addedBy &&
        e1?.uid == e2?.uid &&
        e1?.addedByUid == e2?.addedByUid &&
        e1?.category == e2?.category &&
        e1?.subCategory == e2?.subCategory &&
        e1?.type == e2?.type &&
        e1?.plus == e2?.plus &&
        e1?.minus == e2?.minus &&
        e1?.addedMonth == e2?.addedMonth &&
        e1?.dateCode == e2?.dateCode &&
        e1?.date == e2?.date;
  }

  @override
  int hash(FinanceRecord? e) => const ListEquality().hash([
        e?.title,
        e?.description,
        e?.addedDate,
        e?.addedBy,
        e?.uid,
        e?.addedByUid,
        e?.category,
        e?.subCategory,
        e?.type,
        e?.plus,
        e?.minus,
        e?.addedMonth,
        e?.dateCode,
        e?.date
      ]);

  @override
  bool isValidKey(Object? o) => o is FinanceRecord;
}
