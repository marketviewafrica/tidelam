import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:ff_commons/flutter_flow/lat_lng.dart';
import 'package:ff_commons/flutter_flow/place.dart';
import 'package:ff_commons/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '/auth/firebase_auth/auth_util.dart';

DateTime getStartOfMonth(DateTime date) {
  return DateTime(date.year, date.month, 1);
}

DateTime getStartOfNextMonth() {
  return DateTime(DateTime.now().year, DateTime.now().month + 1, 1);
}

String formatDateFr(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}/${date.year}';
}

int calculerSoldeCoeurs(List<RealisationsRecord> realisations) {
  int total = 0;

  for (final r in realisations) {
    if (r.coeurs != null) {
      total += r.coeurs!;
    }
  }

  return total;
}

int calculerObjectifMensuel(List<CadeauxRecord> cadeaux) {
  int total = 0;
  for (final c in cadeaux) {
    if (c.coeurs != null && c.nombreParMois != null) {
      total += c.coeurs! * c.nombreParMois!;
    }
  }
  return total;
}

double calculerProgressionMensuelle(
  List<RealisationsRecord> realisations,
  List<CadeauxRecord> cadeaux,
) {
  int totalCoeurs = 0;
  for (final r in realisations) {
    if (r.coeurs != null) {
      final parsed = int.tryParse(r.coeurs!.toString());
      if (parsed != null) {
        totalCoeurs += parsed;
      }
    }
  }

  int objectif = 0;
  for (final c in cadeaux) {
    final nbCoeurs = int.tryParse(c.coeurs?.toString() ?? '');
    final nbParMois = int.tryParse(c.nombreParMois?.toString() ?? '');

    if (nbCoeurs != null && nbParMois != null) {
      objectif += nbCoeurs * nbParMois;
    }
  }

  if (objectif == 0) return 0.0;
  return totalCoeurs / objectif;
}

DateTime premierJourMois() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, 1);
}

DateTime premierJourMoisDernier() {
  final now = DateTime.now();
  final moisDernier = DateTime(now.year, now.month - 1, 1);
  return moisDernier;
}

String? cadeauPlusUtilise(
  List<String> nomsCadeaux,
  List<String> userIDs,
  String userIDConnecte,
) {
  final Map<String, int> compteur = {};

  for (int i = 0; i < nomsCadeaux.length; i++) {
    if (userIDs[i] == userIDConnecte) {
      final nom = nomsCadeaux[i];
      if (nom.isNotEmpty) {
        compteur[nom] = (compteur[nom] ?? 0) + 1;
      }
    }
  }

  String? nomMax;
  int maxCount = 0;

  compteur.forEach((nom, count) {
    if (count > maxCount) {
      nomMax = nom;
      maxCount = count;
    }
  });

  return nomMax;
}
