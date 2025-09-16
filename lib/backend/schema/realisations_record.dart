import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RealisationsRecord extends FirestoreRecord {
  RealisationsRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "userID" field.
  String? _userID;
  String get userID => _userID ?? '';
  bool hasUserID() => _userID != null;

  // "date" field.
  DateTime? _date;
  DateTime? get date => _date;
  bool hasDate() => _date != null;

  // "NomCadeau" field.
  String? _nomCadeau;
  String get nomCadeau => _nomCadeau ?? '';
  bool hasNomCadeau() => _nomCadeau != null;

  // "CadeauRef" field.
  DocumentReference? _cadeauRef;
  DocumentReference? get cadeauRef => _cadeauRef;
  bool hasCadeauRef() => _cadeauRef != null;

  // "coeurs" field.
  int? _coeurs;
  int get coeurs => _coeurs ?? 0;
  bool hasCoeurs() => _coeurs != null;

  // "DaterEnregistrement" field.
  DateTime? _daterEnregistrement;
  DateTime? get daterEnregistrement => _daterEnregistrement;
  bool hasDaterEnregistrement() => _daterEnregistrement != null;

  void _initializeFields() {
    _userID = snapshotData['userID'] as String?;
    _date = snapshotData['date'] as DateTime?;
    _nomCadeau = snapshotData['NomCadeau'] as String?;
    _cadeauRef = snapshotData['CadeauRef'] as DocumentReference?;
    _coeurs = castToType<int>(snapshotData['coeurs']);
    _daterEnregistrement = snapshotData['DaterEnregistrement'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Realisations');

  static Stream<RealisationsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RealisationsRecord.fromSnapshot(s));

  static Future<RealisationsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RealisationsRecord.fromSnapshot(s));

  static RealisationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RealisationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RealisationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RealisationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RealisationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RealisationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createRealisationsRecordData({
  String? userID,
  DateTime? date,
  String? nomCadeau,
  DocumentReference? cadeauRef,
  int? coeurs,
  DateTime? daterEnregistrement,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'userID': userID,
      'date': date,
      'NomCadeau': nomCadeau,
      'CadeauRef': cadeauRef,
      'coeurs': coeurs,
      'DaterEnregistrement': daterEnregistrement,
    }.withoutNulls,
  );

  return firestoreData;
}

class RealisationsRecordDocumentEquality
    implements Equality<RealisationsRecord> {
  const RealisationsRecordDocumentEquality();

  @override
  bool equals(RealisationsRecord? e1, RealisationsRecord? e2) {
    return e1?.userID == e2?.userID &&
        e1?.date == e2?.date &&
        e1?.nomCadeau == e2?.nomCadeau &&
        e1?.cadeauRef == e2?.cadeauRef &&
        e1?.coeurs == e2?.coeurs &&
        e1?.daterEnregistrement == e2?.daterEnregistrement;
  }

  @override
  int hash(RealisationsRecord? e) => const ListEquality().hash([
        e?.userID,
        e?.date,
        e?.nomCadeau,
        e?.cadeauRef,
        e?.coeurs,
        e?.daterEnregistrement
      ]);

  @override
  bool isValidKey(Object? o) => o is RealisationsRecord;
}
