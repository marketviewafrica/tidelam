import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CatalogueRecord extends FirestoreRecord {
  CatalogueRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "NomDuCadeau" field.
  String? _nomDuCadeau;
  String get nomDuCadeau => _nomDuCadeau ?? '';
  bool hasNomDuCadeau() => _nomDuCadeau != null;

  // "Description" field.
  String? _description;
  String get description => _description ?? '';
  bool hasDescription() => _description != null;

  // "Type" field.
  String? _type;
  String get type => _type ?? '';
  bool hasType() => _type != null;

  // "bonus" field.
  bool? _bonus;
  bool get bonus => _bonus ?? false;
  bool hasBonus() => _bonus != null;

  // "Niveau" field.
  String? _niveau;
  String get niveau => _niveau ?? '';
  bool hasNiveau() => _niveau != null;

  void _initializeFields() {
    _nomDuCadeau = snapshotData['NomDuCadeau'] as String?;
    _description = snapshotData['Description'] as String?;
    _type = snapshotData['Type'] as String?;
    _bonus = snapshotData['bonus'] as bool?;
    _niveau = snapshotData['Niveau'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Catalogue');

  static Stream<CatalogueRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CatalogueRecord.fromSnapshot(s));

  static Future<CatalogueRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CatalogueRecord.fromSnapshot(s));

  static CatalogueRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CatalogueRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CatalogueRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CatalogueRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CatalogueRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CatalogueRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createCatalogueRecordData({
  String? nomDuCadeau,
  String? description,
  String? type,
  bool? bonus,
  String? niveau,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'NomDuCadeau': nomDuCadeau,
      'Description': description,
      'Type': type,
      'bonus': bonus,
      'Niveau': niveau,
    }.withoutNulls,
  );

  return firestoreData;
}

class CatalogueRecordDocumentEquality implements Equality<CatalogueRecord> {
  const CatalogueRecordDocumentEquality();

  @override
  bool equals(CatalogueRecord? e1, CatalogueRecord? e2) {
    return e1?.nomDuCadeau == e2?.nomDuCadeau &&
        e1?.description == e2?.description &&
        e1?.type == e2?.type &&
        e1?.bonus == e2?.bonus &&
        e1?.niveau == e2?.niveau;
  }

  @override
  int hash(CatalogueRecord? e) => const ListEquality()
      .hash([e?.nomDuCadeau, e?.description, e?.type, e?.bonus, e?.niveau]);

  @override
  bool isValidKey(Object? o) => o is CatalogueRecord;
}
