import 'package:flutter/foundation.dart';
import 'package:flutter_assignment/presentation/login/model/user.dart';
import 'package:flutter_assignment/services/api_service.dart';

class AuthProvider extends ChangeNotifier {
  final _api = ApiService();

  String? token;
  User? user;
  bool loading = false;
  String? error;

  bool get isLoggedIn => token != null;

  Future<bool> login(String username, String password) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      // step 1 — get token
      token = await _api.login(username, password);
      // step 2 — fakestore always returns user id 1 for any valid login
      user = await _api.getUser(1);
      loading = false;
      notifyListeners();
      return true;
    } catch (e) {
      error = 'Invalid username or password';
      loading = false;
      notifyListeners();
      return false;
    }
  }

  void logout() {
    token = null;
    user = null;
    notifyListeners();
  }
}