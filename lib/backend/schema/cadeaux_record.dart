import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Liste des cadeaux
class CadeauxRecord extends FirestoreRecord {
  CadeauxRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "Coeurs" field.
  int? _coeurs;
  int get coeurs => _coeurs ?? 0;
  bool hasCoeurs() => _coeurs != null;

  // "NomDuCadeau" field.
  String? _nomDuCadeau;
  String get nomDuCadeau => _nomDuCadeau ?? '';
  bool hasNomDuCadeau() => _nomDuCadeau != null;

  // "NombreParMois" field.
  int? _nombreParMois;
  int get nombreParMois => _nombreParMois ?? 0;
  bool hasNombreParMois() => _nombreParMois != null;

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "creatorUID" field.
  String? _creatorUID;
  String get creatorUID => _creatorUID ?? '';
  bool hasCreatorUID() => _creatorUID != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "bonus" field.
  bool? _bonus;
  bool get bonus => _bonus ?? false;
  bool hasBonus() => _bonus != null;

  void _initializeFields() {
    _description = snapshotData['Description'] as String?;
    _coeurs = castToType<int>(snapshotData['Coeurs']);
    _nomDuCadeau = snapshotData['NomDuCadeau'] as String?;
    _nombreParMois = castToType<int>(snapshotData['NombreParMois']);
    _type = snapshotData['Type'] as String?;
    _creatorUID = snapshotData['creatorUID'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _bonus = snapshotData['bonus'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Cadeaux');

  static Stream<CadeauxRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CadeauxRecord.fromSnapshot(s));

  static Future<CadeauxRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CadeauxRecord.fromSnapshot(s));

  static CadeauxRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CadeauxRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CadeauxRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CadeauxRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CadeauxRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CadeauxRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCadeauxRecordData({
  String? description,
  int? coeurs,
  String? nomDuCadeau,
  int? nombreParMois,
  String? type,
  String? creatorUID,
  DateTime? createdTime,
  bool? bonus,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Description': description,
      'Coeurs': coeurs,
      'NomDuCadeau': nomDuCadeau,
      'NombreParMois': nombreParMois,
      'Type': type,
      'creatorUID': creatorUID,
      'created_time': createdTime,
      'bonus': bonus,
    }.withoutNulls,
  );

  return firestoreData;
}

class CadeauxRecordDocumentEquality implements Equality<CadeauxRecord> {
  const CadeauxRecordDocumentEquality();

  @override
  bool equals(CadeauxRecord? e1, CadeauxRecord? e2) {
    return e1?.description == e2?.description &&
        e1?.coeurs == e2?.coeurs &&
        e1?.nomDuCadeau == e2?.nomDuCadeau &&
        e1?.nombreParMois == e2?.nombreParMois &&
        e1?.type == e2?.type &&
        e1?.creatorUID == e2?.creatorUID &&
        e1?.createdTime == e2?.createdTime &&
        e1?.bonus == e2?.bonus;
  }

  @override
  int hash(CadeauxRecord? e) => const ListEquality().hash([
        e?.description,
        e?.coeurs,
        e?.nomDuCadeau,
        e?.nombreParMois,
        e?.type,
        e?.creatorUID,
        e?.createdTime,
        e?.bonus
      ]);

  @override
  bool isValidKey(Object? o) => o is CadeauxRecord;
}
