import '/flutter_flow/flutter_flow_util.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'confidentialite_model.dart';
export 'confidentialite_model.dart';

class ConfidentialiteWidget extends StatefulWidget {
  const ConfidentialiteWidget({super.key});

  static String routeName = 'Confidentialite';
  static String routePath = '/confidentialite';

  @override
  State<ConfidentialiteWidget> createState() => _ConfidentialiteWidgetState();
}

class _ConfidentialiteWidgetState extends State<ConfidentialiteWidget> {
  late ConfidentialiteModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ConfidentialiteModel());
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
                        'Politique de Confidentialité',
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
                                    'Politique de Confidentialité – Tidelam\nDernière mise à jour : 18/07/2025\n\nLa présente Politique de Confidentialité définit la manière dont Tidelam – La Tirelire de l’Amour collecte, utilise, protège et gère les données des utilisateurs. En utilisant l’application, vous acceptez pleinement cette politique.\n\n',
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
                                    '1. Collecte des données personnelles\nNous recueillons uniquement les données strictement nécessaires au bon fonctionnement de l’application :\n\nAdresse e-mail et mot de passe (à la création du compte)\n\nIdentifiant unique utilisateur (UID Firebase)\n\nNom ou pseudo (si fourni volontairement)\n\nInformations liées à l’utilisation de l’application (création de cadeaux, attribution de points, invitations, etc.)\n\nAucune donnée sensible (comme des informations bancaires, médicales, ou de géolocalisation) n’est collectée sans consentement explicite.\n\n',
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
                                    '2. Finalité de la collecte\nLes données sont collectées dans les buts suivants :\n\nCréer et gérer les comptes utilisateurs\n\nPermettre le fonctionnement des fonctionnalités de Tidelam\n\nPersonnaliser l’expérience utilisateur\n\nAssurer la sécurité, la stabilité et la maintenance de l’application\n\nProduire des statistiques anonymisées d’usage à des fins d’amélioration continue\n\nEn aucun cas, vos données ne sont vendues ou cédées à des tiers à des fins commerciales.\n\n',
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
                                    '3. Confidentialité des échanges\nLes interactions au sein du couple (cadeaux créés, points échangés, messages entre partenaires) restent privées et ne sont accessibles qu’aux deux partenaires. Aucun tiers, y compris les administrateurs de Tidelam, ne peut consulter ces contenus.\n\n',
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
                                    '4. Hébergement et sécurité\nLes données sont hébergées sur Firebase (Google Cloud Firestore), dans des environnements sécurisés, conformes aux standards les plus stricts de sécurité et de protection des données (notamment RGPD/CCPA).\n\nDes mesures techniques et organisationnelles sont mises en place pour éviter :\n\nLes accès non autorisés\n\nLa perte ou la corruption de données\n\nLes fuites ou intrusions externes\n\nCependant, aucun système n’étant infaillible, Tidelam décline toute responsabilité en cas de faille, d’attaque ou de violation de données indépendante de sa volonté.ièrement les CGU mises à jour. Aucune notification individuelle n’est requise de notre part.\n\n',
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
                                    '5. Accès, modification et suppression\nChaque utilisateur peut, à tout moment :\n\nModifier ses informations personnelles depuis son compte\n\nSupprimer son compte, entraînant l’effacement de toutes les données associées\n\nToute suppression est définitive et irréversible.un changement des règles du jeu.\n\nEn acceptant ces CGU, l’utilisateur reconnaît expressément utiliser l’application sous son entière et exclusive responsabilité. Aucune compensation financière, morale ou juridique ne pourra être exigée à quelque titre que ce soit.\n\n',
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
                                    '6. Cookies et outils de mesure\nTidelam n’utilise pas de cookies publicitaires. Nous pouvons utiliser, à l’avenir, des traceurs techniques ou analytiques pour mesurer l’usage de l’app (par exemple via Google Analytics for Firebase), uniquement dans une logique d’amélioration interne.\n\n',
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
                                    '7. Évolutivité de la politique\nTidelam se réserve le droit de modifier à tout moment, et sans préavis, tout ou partie de cette Politique de Confidentialité, en fonction de l’évolution des lois, des technologies ou des besoins du service.\n\nCes modifications entrent en vigueur immédiatement dès leur publication. L’usage continu de l’application constitue une acceptation irrévocable des modifications, même sans notification individuelle.\n\n',
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text:
                                    '8. Clause de non-responsabilité absolue\nEn utilisant Tidelam, vous reconnaissez expressément que :\n\nVous utilisez l’application en toute connaissance de cause et sous votre entière responsabilité ;\n\nTidelam ne pourra, en aucun cas, être tenu responsable, de manière directe ou indirecte, pour :\n\nun mauvais usage de l’application ;\n\nune perte de données, une rupture de couple, un conflit entre partenaires ou tout autre effet émotionnel ou relationnel ;\n\nun problème technique ou un dysfonctionnement indépendant de notre volonté.\n\nAucune compensation financière, morale ou juridique ne pourra être exigée.\n\n',
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text:
                                    '9. Contact\nPour toute question liée à vos données personnelles, vous pouvez nous contacter à l’adresse suivante:\ncontact@tidelam.com\n\n',
                                style: TextStyle(),
                              ),
                              TextSpan(
                                text:
                                    'Chez Tidelam, votre intimité est sacrée.\nVotre couple, vos règles. Nous, on s’occupe juste d’y ajouter une touche d’amour 💖',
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
