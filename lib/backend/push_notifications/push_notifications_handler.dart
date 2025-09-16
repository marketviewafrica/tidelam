import 'dart:async';

import 'serialization_util.dart';
import '/backend/backend.dart';
import 'package:ff_theme/flutter_flow/flutter_flow_theme.dart';
import '../../flutter_flow/flutter_flow_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';


final _handledMessageIds = <String?>{};

class PushNotificationsHandler extends StatefulWidget {
  const PushNotificationsHandler({Key? key, required this.child})
      : super(key: key);

  final Widget child;

  @override
  _PushNotificationsHandlerState createState() =>
      _PushNotificationsHandlerState();
}

class _PushNotificationsHandlerState extends State<PushNotificationsHandler> {
  bool _loading = false;

  Future handleOpenedPushNotification() async {
    if (isWeb) {
      return;
    }

    final notification = await FirebaseMessaging.instance.getInitialMessage();
    if (notification != null) {
      await _handlePushNotification(notification);
    }
    FirebaseMessaging.onMessageOpenedApp.listen(_handlePushNotification);
  }

  Future _handlePushNotification(RemoteMessage message) async {
    if (_handledMessageIds.contains(message.messageId)) {
      return;
    }
    _handledMessageIds.add(message.messageId);

    safeSetState(() => _loading = true);
    try {
      final initialPageName = message.data['initialPageName'] as String;
      final initialParameterData = getInitialParameterData(message.data);
      final parametersBuilder = parametersBuilderMap[initialPageName];
      if (parametersBuilder != null) {
        final parameterData = await parametersBuilder(initialParameterData);
        if (mounted) {
          context.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        } else {
          appNavigatorKey.currentContext?.pushNamed(
            initialPageName,
            pathParameters: parameterData.pathParameters,
            extra: parameterData.extra,
          );
        }
      }
    } catch (e) {
      print('Error: $e');
    } finally {
      safeSetState(() => _loading = false);
    }
  }

  @override
  void initState() {
    super.initState();
    SchedulerBinding.instance.addPostFrameCallback((_) {
      handleOpenedPushNotification();
    });
  }

  @override
  Widget build(BuildContext context) => _loading
      ? Container(
          color: FlutterFlowTheme.of(context).primary,
          child: Center(
            child: Image.asset(
              'assets/images/Tidelam-fond.png',
              width: MediaQuery.sizeOf(context).width * 0.8,
              fit: BoxFit.scaleDown,
            ),
          ),
        )
      : widget.child;
}

class ParameterData {
  const ParameterData(
      {this.requiredParams = const {}, this.allParams = const {}});
  final Map<String, String?> requiredParams;
  final Map<String, dynamic> allParams;

  Map<String, String> get pathParameters => Map.fromEntries(
        requiredParams.entries
            .where((e) => e.value != null)
            .map((e) => MapEntry(e.key, e.value!)),
      );
  Map<String, dynamic> get extra => Map.fromEntries(
        allParams.entries.where((e) => e.value != null),
      );

  static Future<ParameterData> Function(Map<String, dynamic>) none() =>
      (data) async => ParameterData();
}

final parametersBuilderMap =
    <String, Future<ParameterData> Function(Map<String, dynamic>)>{
  'HomePage': ParameterData.none(),
  'Cadeaux': ParameterData.none(),
  'Authentification': ParameterData.none(),
  'Onboarding': ParameterData.none(),
  'ForgotPassword': ParameterData.none(),
  'CadeauForm': ParameterData.none(),
  'Realisations': ParameterData.none(),
  'Setting': ParameterData.none(),
  'Aiguillage': ParameterData.none(),
  'Conditions': ParameterData.none(),
  'Confidentialite': ParameterData.none(),
  'CadeauFormEdit': (data) async => ParameterData(
        allParams: {
          'giftParam': await getDocumentParameter<CadeauxRecord>(
              data, 'giftParam', CadeauxRecord.fromSnapshot),
        },
      ),
  'Notifications': ParameterData.none(),
  'Profil': ParameterData.none(),
  'CadeauxComplice': ParameterData.none(),
  'HomePageComplice': ParameterData.none(),
  'SendEmail': ParameterData.none(),
  'SettingComplice': ParameterData.none(),
  'CreationCompte': (data) async => ParameterData(
        allParams: {
          'defaultIsCreator': getParameter<bool>(data, 'defaultIsCreator'),
        },
      ),
  'RealisationsComplice': ParameterData.none(),
  'RedirectPage': ParameterData.none(),
  'CadeauFormIA': ParameterData.none(),
  'HelpMeWriteCopy': ParameterData.none(),
  'CadeauFormCatalogue': ParameterData.none(),
  'Notification': ParameterData.none(),
  'NotificationComplice': ParameterData.none(),
};

Map<String, dynamic> getInitialParameterData(Map<String, dynamic> data) {
  try {
    final parameterDataStr = data['parameterData'];
    if (parameterDataStr == null ||
        parameterDataStr is! String ||
        parameterDataStr.isEmpty) {
      return {};
    }
    return jsonDecode(parameterDataStr) as Map<String, dynamic>;
  } catch (e) {
    print('Error parsing parameter data: $e');
    return {};
  }
}
