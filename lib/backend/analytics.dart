// ANALYTICS GENÉRICO - SIN FIREBASE
import 'package:flutter/foundation.dart';

// Funciones de analytics genéricas (sin Firebase)
void logFirebaseEvent(String eventName, {Map<String, dynamic>? parameters}) {
  if (kDebugMode) {
    print('Analytics Event: $eventName');
    if (parameters != null) {
      print('Parameters: $parameters');
    }
  }
  // No hace nada - Analytics deshabilitado
}

void logAuthEvent(dynamic user, String method) {
  if (kDebugMode) {
    print('Auth Event: $method for user: $user');
  }
  // No hace nada - Analytics deshabilitado
}

void setCurrentScreen({String? screenName, String? screenClassOverride}) {
  if (kDebugMode) {
    print('Screen: $screenName');
  }
  // No hace nada - Analytics deshabilitado
}

void setUserId(String? id) {
  if (kDebugMode) {
    print('User ID: $id');
  }
  // No hace nada - Analytics deshabilitado
}

void setUserProperty({String? name, String? value}) {
  if (kDebugMode) {
    print('User Property: $name = $value');
  }
  // No hace nada - Analytics deshabilitado
}
