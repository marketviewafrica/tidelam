import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

/// Comptes Utilisateurs
class UsersRecord extends FirestoreRecord {
  UsersRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "email" field.
  String? _email;
  String get email => _email ?? '';
  bool hasEmail() => _email != null;

  // "prenom" field.
  String? _prenom;
  String get prenom => _prenom ?? '';
  bool hasPrenom() => _prenom != null;

  // "genre" field.
  String? _genre;
  String get genre => _genre ?? '';
  bool hasGenre() => _genre != null;

  // "isCreator" field.
  bool? _isCreator;
  bool get isCreator => _isCreator ?? false;
  bool hasIsCreator() => _isCreator != null;

  // "partnerUID" field.
  String? _partnerUID;
  String get partnerUID => _partnerUID ?? '';
  bool hasPartnerUID() => _partnerUID != null;

  // "hasOnboarded" field.
  bool? _hasOnboarded;
  bool get hasOnboarded => _hasOnboarded ?? false;
  bool hasHasOnboarded() => _hasOnboarded != null;

  // "createdAt" field.
  DateTime? _createdAt;
  DateTime? get createdAt => _createdAt;
  bool hasCreatedAt() => _createdAt != null;

  // "display_name" field.
  String? _displayName;
  String get displayName => _displayName ?? '';
  bool hasDisplayName() => _displayName != null;

  // "partnerEmail" field.
  String? _partnerEmail;
  String get partnerEmail => _partnerEmail ?? '';
  bool hasPartnerEmail() => _partnerEmail != null;

  // "limiteNbCadeaux" field.
  int? _limiteNbCadeaux;
  int get limiteNbCadeaux => _limiteNbCadeaux ?? 0;
  bool hasLimiteNbCadeaux() => _limiteNbCadeaux != null;

  // "photo_url" field.
  String? _photoUrl;
  String get photoUrl => _photoUrl ?? '';
  bool hasPhotoUrl() => _photoUrl != null;

  // "created_time" field.
  DateTime? _createdTime;
  DateTime? get createdTime => _createdTime;
  bool hasCreatedTime() => _createdTime != null;

  // "phone_number" field.
  String? _phoneNumber;
  String get phoneNumber => _phoneNumber ?? '';
  bool hasPhoneNumber() => _phoneNumber != null;

  // "fcmToken" field.
  String? _fcmToken;
  String get fcmToken => _fcmToken ?? '';
  bool hasFcmToken() => _fcmToken != null;

  // "notifSysteme" field.
  bool? _notifSysteme;
  bool get notifSysteme => _notifSysteme ?? false;
  bool hasNotifSysteme() => _notifSysteme != null;

  // "notifJeu" field.
  bool? _notifJeu;
  bool get notifJeu => _notifJeu ?? false;
  bool hasNotifJeu() => _notifJeu != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as String?;
    _email = snapshotData['email'] as String?;
    _prenom = snapshotData['prenom'] as String?;
    _genre = snapshotData['genre'] as String?;
    _isCreator = snapshotData['isCreator'] as bool?;
    _partnerUID = snapshotData['partnerUID'] as String?;
    _hasOnboarded = snapshotData['hasOnboarded'] as bool?;
    _createdAt = snapshotData['createdAt'] as DateTime?;
    _displayName = snapshotData['display_name'] as String?;
    _partnerEmail = snapshotData['partnerEmail'] as String?;
    _limiteNbCadeaux = castToType<int>(snapshotData['limiteNbCadeaux']);
    _photoUrl = snapshotData['photo_url'] as String?;
    _createdTime = snapshotData['created_time'] as DateTime?;
    _phoneNumber = snapshotData['phone_number'] as String?;
    _fcmToken = snapshotData['fcmToken'] as String?;
    _notifSysteme = snapshotData['notifSysteme'] as bool?;
    _notifJeu = snapshotData['notifJeu'] as bool?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Users');

  static Stream<UsersRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => UsersRecord.fromSnapshot(s));

  static Future<UsersRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => UsersRecord.fromSnapshot(s));

  static UsersRecord fromSnapshot(DocumentSnapshot snapshot) => UsersRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UsersRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UsersRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UsersRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UsersRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUsersRecordData({
  String? uid,
  String? email,
  String? prenom,
  String? genre,
  bool? isCreator,
  String? partnerUID,
  bool? hasOnboarded,
  DateTime? createdAt,
  String? displayName,
  String? partnerEmail,
  int? limiteNbCadeaux,
  String? photoUrl,
  DateTime? createdTime,
  String? phoneNumber,
  String? fcmToken,
  bool? notifSysteme,
  bool? notifJeu,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'email': email,
      'prenom': prenom,
      'genre': genre,
      'isCreator': isCreator,
      'partnerUID': partnerUID,
      'hasOnboarded': hasOnboarded,
      'createdAt': createdAt,
      'display_name': displayName,
      'partnerEmail': partnerEmail,
      'limiteNbCadeaux': limiteNbCadeaux,
      'photo_url': photoUrl,
      'created_time': createdTime,
      'phone_number': phoneNumber,
      'fcmToken': fcmToken,
      'notifSysteme': notifSysteme,
      'notifJeu': notifJeu,
    }.withoutNulls,
  );

  return firestoreData;
}

class UsersRecordDocumentEquality implements Equality<UsersRecord> {
  const UsersRecordDocumentEquality();

  @override
  bool equals(UsersRecord? e1, UsersRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.email == e2?.email &&
        e1?.prenom == e2?.prenom &&
        e1?.genre == e2?.genre &&
        e1?.isCreator == e2?.isCreator &&
        e1?.partnerUID == e2?.partnerUID &&
        e1?.hasOnboarded == e2?.hasOnboarded &&
        e1?.createdAt == e2?.createdAt &&
        e1?.displayName == e2?.displayName &&
        e1?.partnerEmail == e2?.partnerEmail &&
        e1?.limiteNbCadeaux == e2?.limiteNbCadeaux &&
        e1?.photoUrl == e2?.photoUrl &&
        e1?.createdTime == e2?.createdTime &&
        e1?.phoneNumber == e2?.phoneNumber &&
        e1?.fcmToken == e2?.fcmToken &&
        e1?.notifSysteme == e2?.notifSysteme &&
        e1?.notifJeu == e2?.notifJeu;
  }

  @override
  int hash(UsersRecord? e) => const ListEquality().hash([
        e?.uid,
        e?.email,
        e?.prenom,
        e?.genre,
        e?.isCreator,
        e?.partnerUID,
        e?.hasOnboarded,
        e?.createdAt,
        e?.displayName,
        e?.partnerEmail,
        e?.limiteNbCadeaux,
        e?.photoUrl,
        e?.createdTime,
        e?.phoneNumber,
        e?.fcmToken,
        e?.notifSysteme,
        e?.notifJeu
      ]);

  @override
  bool isValidKey(Object? o) => o is UsersRecord;
}
