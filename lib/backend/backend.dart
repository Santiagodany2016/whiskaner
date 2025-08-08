// BACKEND STUB - SIN FIREBASE
// Solo contiene las clases mínimas necesarias para que compile

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../flutter_flow/lat_lng.dart';

// Clase stub para DocumentReference
class DocumentReference {
  final String path;
  DocumentReference(this.path);

  DocumentReference? get parent => null;
  String get id => path.split('/').last;

  Future<void> set(Map<String, dynamic> data) async {
    if (kDebugMode) {
      print('Stub: Setting document at $path');
    }
  }

  Future<void> update(Map<String, dynamic> data) async {
    if (kDebugMode) {
      print('Stub: Updating document at $path');
    }
  }

  Future<DocumentSnapshot> get() async {
    return DocumentSnapshot(this);
  }
}

// Clase stub para DocumentSnapshot
class DocumentSnapshot {
  final DocumentReference reference;
  DocumentSnapshot(this.reference);

  bool get exists => true;
  Map<String, dynamic> data() => {};
}

// Clase stub para CollectionReference
class CollectionReference {
  final String path;
  CollectionReference(this.path);

  DocumentReference doc([String? id]) {
    final docId = id ?? 'stub_doc_${DateTime.now().millisecondsSinceEpoch}';
    return DocumentReference('$path/$docId');
  }

  Future<DocumentReference> add(Map<String, dynamic> data) async {
    return doc();
  }
}

// Clase base para records
abstract class FirestoreRecord {
  DocumentReference get reference => DocumentReference('stub/path');
  String get ffRef => reference.path;
}

// Clase stub para UsersRecord
class UsersRecord extends FirestoreRecord {
  String? email;
  String? displayName;

  UsersRecord({this.email, this.displayName});

  static CollectionReference get collection => CollectionReference('users');
}

// Clase stub para MessagesRecord
class MessagesRecord extends FirestoreRecord {
  String? message;
  String? user;
  DateTime? timestamp;
  bool? isBot;

  MessagesRecord({this.message, this.user, this.timestamp, this.isBot});

  static CollectionReference get collection => CollectionReference('messages');
}

// Funciones helper
Map<String, dynamic> createUsersRecordData({
  String? email,
  String? displayName,
  String? photoUrl,
  DateTime? createdTime,
}) {
  return {
    'email': email,
    'display_name': displayName,
    'photo_url': photoUrl,
    'created_time': createdTime?.millisecondsSinceEpoch ??
        DateTime.now().millisecondsSinceEpoch,
  };
}

// Typedef para RecordBuilder
typedef RecordBuilder<T> = T Function();

// Función safeGet
T? safeGet<T>(T Function() getter) {
  try {
    return getter();
  } catch (e) {
    return null;
  }
}

// Extensión para Color
extension ColorExtension on Color {
  String toCssString() {
    return '#${value.toRadixString(16).padLeft(8, '0').substring(2)}';
  }
}

// Función fromCssColor
Color fromCssColor(String cssColor) {
  if (cssColor.startsWith('#')) {
    cssColor = cssColor.substring(1);
  }
  if (cssColor.length == 6) {
    cssColor = 'FF$cssColor';
  }
  return Color(int.parse(cssColor, radix: 16));
}

// Stub para FirebaseFirestore
class FirebaseFirestore {
  static FirebaseFirestore get instance => FirebaseFirestore._();
  FirebaseFirestore._();

  DocumentReference doc(String path) => DocumentReference(path);
  CollectionReference collection(String path) => CollectionReference(path);
}
