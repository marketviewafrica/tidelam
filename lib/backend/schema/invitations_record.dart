import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class InvitationsRecord extends FirestoreRecord {
  InvitationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "fromUID" field.
  String? _fromUID;
  String get fromUID => _fromUID ?? '';
  bool hasFromUID() => _fromUID != null;

  // "toEmail" field.
  String? _toEmail;
  String get toEmail => _toEmail ?? '';
  bool hasToEmail() => _toEmail != null;

  // "status" field.
  String? _status;
  String get status => _status ?? '';
  bool hasStatus() => _status != null;

  // "timestamp" field.
  DateTime? _timestamp;
  DateTime? get timestamp => _timestamp;
  bool hasTimestamp() => _timestamp != null;

  // "invitationCode" field.
  String? _invitationCode;
  String get invitationCode => _invitationCode ?? '';
  bool hasInvitationCode() => _invitationCode != null;

  // "used" field.
  bool? _used;
  bool get used => _used ?? false;
  bool hasUsed() => _used != null;

  // "toUID" field.
  String? _toUID;
  String get toUID => _toUID ?? '';
  bool hasToUID() => _toUID != null;

  void _initializeFields() {
    _fromUID = snapshotData['fromUID'] as String?;
    _toEmail = snapshotData['toEmail'] as String?;
    _status = snapshotData['status'] as String?;
    _timestamp = snapshotData['timestamp'] as DateTime?;
    _invitationCode = snapshotData['invitationCode'] as String?;
    _used = snapshotData['used'] as bool?;
    _toUID = snapshotData['toUID'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('invitations');

  static Stream<InvitationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => InvitationsRecord.fromSnapshot(s));

  static Future<InvitationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => InvitationsRecord.fromSnapshot(s));

  static InvitationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      InvitationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static InvitationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      InvitationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'InvitationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is InvitationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createInvitationsRecordData({
  String? fromUID,
  String? toEmail,
  String? status,
  DateTime? timestamp,
  String? invitationCode,
  bool? used,
  String? toUID,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'fromUID': fromUID,
      'toEmail': toEmail,
      'status': status,
      'timestamp': timestamp,
      'invitationCode': invitationCode,
      'used': used,
      'toUID': toUID,
    }.withoutNulls,
  );

  return firestoreData;
}

class InvitationsRecordDocumentEquality implements Equality<InvitationsRecord> {
  const InvitationsRecordDocumentEquality();

  @override
  bool equals(InvitationsRecord? e1, InvitationsRecord? e2) {
    return e1?.fromUID == e2?.fromUID &&
        e1?.toEmail == e2?.toEmail &&
        e1?.status == e2?.status &&
        e1?.timestamp == e2?.timestamp &&
        e1?.invitationCode == e2?.invitationCode &&
        e1?.used == e2?.used &&
        e1?.toUID == e2?.toUID;
  }

  @override
  int hash(InvitationsRecord? e) => const ListEquality().hash([
        e?.fromUID,
        e?.toEmail,
        e?.status,
        e?.timestamp,
        e?.invitationCode,
        e?.used,
        e?.toUID
      ]);

  @override
  bool isValidKey(Object? o) => o is InvitationsRecord;
}
