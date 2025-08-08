// PROVIDER STUB PARA AUTENTICACIÓN
import 'package:flutter/foundation.dart';
import 'firebase_auth/auth_util.dart';

// Provider stub para BaseAuthUser
class BaseAuthUserProvider extends ChangeNotifier {
  BaseAuthUser? _user = currentUser;

  BaseAuthUser? get user => _user;

  bool get loggedIn => _user != null;

  void setUser(BaseAuthUser? user) {
    _user = user;
    notifyListeners();
  }

  void updateUser(BaseAuthUser user) {
    _user = user;
    notifyListeners();
  }

  void clearUser() {
    _user = null;
    notifyListeners();
  }
}

// Instancia global
final BaseAuthUserProvider authUserProvider = BaseAuthUserProvider();
