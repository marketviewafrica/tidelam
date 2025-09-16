import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'conditions_model.dart';
export 'conditions_model.dart';

class ConditionsWidget extends StatefulWidget {
  const ConditionsWidget({super.key});

  static String routeName = 'Conditions';
  static String routePath = '/conditions';

  @override
  State<ConditionsWidget> createState() => _ConditionsWidgetState();
}

class _ConditionsWidgetState extends State<ConditionsWidget> {
  late ConditionsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ConditionsModel());
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: Padding(
          padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 20.0),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.max,
              children: [
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 20.0, 20.0, 10.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 60.0, 0.0, 0.0),
                        child: InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            context.safePop();
                          },
                          child: Icon(
                            Icons.arrow_back,
                            color: FlutterFlowTheme.of(context).primary,
                            size: 24.0,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 20.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Text(
                        'Conditions d\'utilisation',
                        style:
                            FlutterFlowTheme.of(context).headlineSmall.override(
                                  font: GoogleFonts.interTight(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineSmall
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .headlineSmall
                                      .fontStyle,
                                ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(20.0, 0.0, 20.0, 100.0),
                  child: Row(
                    mainAxisSize: MainAxisSize.max,
                    children: [
                      Flexible(
                        child: RichText(
                          textScaler: MediaQuery.of(context).textScaler,
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text:
                                    'Conditions Générales d’Utilisation – Tidelam\n\nDernière mise à jour : 18/07/2025\n\nBienvenue sur Tidelam, l’application qui récompense l’amour au quotidien. En accédant ou en utilisant notre service, vous acceptez, sans réserve, l’intégralité des présentes Conditions Générales d’Utilisation (CGU). Veuillez les lire attentivement.\n\n',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text:
                                    '1. Objet\nTidelam est une application destinée aux couples souhaitant renforcer leur complicité via un système de récompenses et de cadeaux symboliques. Elle permet de valoriser les petites attentions quotidiennes à travers un système de points et de surprises.\n\n',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FontWeight.normal,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.normal,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text:
                                    '2. Création de compte et fonctionnement\nUn utilisateur (\"le/la Coquin(e)\") crée un compte, puis invite son/sa partenaire (\"le/la Complice\") via un lien sécurisé.\n\nChaque couple définit ensemble le barème de points attribués aux attentions du quotidien.\n\nLes points accumulés permettent de débloquer des cadeaux prédéfinis.\n\n',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text:
                                    '3. Monétisation et abonnement\nGratuité initiale : Tidelam est gratuit pendant une période de 3 mois à compter de la date de création du compte.\n\nAbonnement : À l’issue de cette période, l’accès complet à l’application nécessite un abonnement mensuel payant. Le prix et les modalités d’abonnement sont indiqués dans l’application et peuvent être modifiés à tout moment.\n\nLimitation des cadeaux : Chaque utilisateur a droit à la création de 5 cadeaux maximum gratuitement.\n\nExtensions payantes : Il est possible d’acheter des packs supplémentaires de 5 cadeaux à chaque fois, via l’espace boutique intégré à l’application.\n\n',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text:
                                    '4. Modifications et évolutivité du service\nTidelam se réserve le droit, à tout moment et sans préavis, de modifier, suspendre, ou supprimer tout ou partie des fonctionnalités, de l’interface, des règles, du modèle de monétisation, ou du contenu de l’application.\n\nCes modifications s’appliquent immédiatement dès leur publication ou mise en ligne.\n\nEn continuant à utiliser l’application, vous acceptez irrévocablement toutes les modifications, qu’elles soient techniques, commerciales, fonctionnelles, esthétiques ou tarifaires.\n\nIl vous appartient de consulter régulièrement les CGU mises à jour. Aucune notification individuelle n’est requise de notre part.\n\n',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text:
                                    '5. Limitation de responsabilité absolue\nEn aucun cas, les créateurs, développeurs, partenaires, affiliés ou toute autre entité liée à Tidelam ne pourront être tenus responsables :\n\nd’un dysfonctionnement technique, erreur de synchronisation, perte de données, interruption temporaire ou définitive de service ;\n\nd’une mauvaise interprétation du contenu, d’un usage détourné de l’application ou d’un impact sur la relation du couple ;\n\nd’une insatisfaction liée à une mise à jour, une suppression de fonctionnalité, une modification tarifaire ou un changement des règles du jeu.\n\nEn acceptant ces CGU, l’utilisateur reconnaît expressément utiliser l’application sous son entière et exclusive responsabilité. Aucune compensation financière, morale ou juridique ne pourra être exigée à quelque titre que ce soit.\n\n',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text:
                                    '6. Utilisation appropriée\nTidelam est strictement réservé à un usage privé, bienveillant et respectueux entre deux partenaires consentants.\n\nTout usage contraire à l’esprit ludique et complice de l’application entraînera la suspension immédiate du compte sans préavis.\n\n',
                                style: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .override(
                                      font: GoogleFonts.inter(
                                        fontWeight: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontWeight,
                                        fontStyle: FlutterFlowTheme.of(context)
                                            .bodyMedium
                                            .fontStyle,
                                      ),
                                      letterSpacing: 0.0,
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                              ),
                              TextSpan(
                                text:
                                    '7. Propriété intellectuelle\nLe nom, le logo, le design, les textes et les fonctionnalités de Tidelam sont protégés et restent la propriété exclusive des créateurs.\n\nToute reproduction, diffusion ou exploitation non autorisée est strictement interdite.\n\n',
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text:
                                    '8. Protection des données\nLes données personnelles collectées sont traitées avec soin, uniquement dans le cadre du bon fonctionnement de l’application.\n\nPour plus de détails, consultez notre [Politique de Confidentialité].\n\n',
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text:
                                    '9. Contact\nPour toute question ou suggestion, vous pouvez nous écrire à : contact@tidelam.com\n\n',
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text:
                                    'L’amour évolue, Tidelam aussi.\nEt c’est toujours vous qui décidez d’en faire un jeu complice ou magique 💖\n',
                                style: TextStyle(),
                              )
                            ],
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
