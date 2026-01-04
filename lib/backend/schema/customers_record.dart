import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CustomersRecord extends FirestoreRecord {
  CustomersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "customer_name" field.
  String? _customerName;
  String get customerName => _customerName ?? '';
  bool hasCustomerName() => _customerName != null;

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

  // "details" field.
  String? _details;
  String get details => _details ?? '';
  bool hasDetails() => _details != null;

  // "customer_id" field.
  DocumentReference? _customerId;
  DocumentReference? get customerId => _customerId;
  bool hasCustomerId() => _customerId != null;

  void _initializeFields() {
    _customerName = snapshotData['customer_name'] as String?;
    _addedDate = snapshotData['added_date'] as DateTime?;
    _addedBy = snapshotData['added_by'] as String?;
    _uid = snapshotData['uid'] as String?;
    _details = snapshotData['details'] as String?;
    _customerId = snapshotData['customer_id'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('customers');

  static Stream<CustomersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CustomersRecord.fromSnapshot(s));

  static Future<CustomersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CustomersRecord.fromSnapshot(s));

  static CustomersRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CustomersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CustomersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CustomersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CustomersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CustomersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCustomersRecordData({
  String? customerName,
  DateTime? addedDate,
  String? addedBy,
  String? uid,
  String? details,
  DocumentReference? customerId,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'customer_name': customerName,
      'added_date': addedDate,
      'added_by': addedBy,
      'uid': uid,
      'details': details,
      'customer_id': customerId,
    }.withoutNulls,
  );

  return firestoreData;
}

class CustomersRecordDocumentEquality implements Equality<CustomersRecord> {
  const CustomersRecordDocumentEquality();

  @override
  bool equals(CustomersRecord? e1, CustomersRecord? e2) {
    return e1?.customerName == e2?.customerName &&
        e1?.addedDate == e2?.addedDate &&
        e1?.addedBy == e2?.addedBy &&
        e1?.uid == e2?.uid &&
        e1?.details == e2?.details &&
        e1?.customerId == e2?.customerId;
  }

  @override
  int hash(CustomersRecord? e) => const ListEquality().hash([
        e?.customerName,
        e?.addedDate,
        e?.addedBy,
        e?.uid,
        e?.details,
        e?.customerId
      ]);

  @override
  bool isValidKey(Object? o) => o is CustomersRecord;
}
