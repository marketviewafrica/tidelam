import 'package:flutter/material.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {}

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  String _partnerUID = '';
  String get partnerUID => _partnerUID;
  set partnerUID(String value) {
    _partnerUID = value;
  }

  String _CadeauIA = '';
  String get CadeauIA => _CadeauIA;
  set CadeauIA(String value) {
    _CadeauIA = value;
  }

  String _CatalogueTitre = '';
  String get CatalogueTitre => _CatalogueTitre;
  set CatalogueTitre(String value) {
    _CatalogueTitre = value;
  }

  String _CatalogueTexte = '';
  String get CatalogueTexte => _CatalogueTexte;
  set CatalogueTexte(String value) {
    _CatalogueTexte = value;
  }

  String _CatalogueType = '';
  String get CatalogueType => _CatalogueType;
  set CatalogueType(String value) {
    _CatalogueType = value;
  }

  bool _CatalogueBonuss = false;
  bool get CatalogueBonuss => _CatalogueBonuss;
  set CatalogueBonuss(bool value) {
    _CatalogueBonuss = value;
  }

  bool _ShakePhone = false;
  bool get ShakePhone => _ShakePhone;
  set ShakePhone(bool value) {
    _ShakePhone = value;
  }
}
