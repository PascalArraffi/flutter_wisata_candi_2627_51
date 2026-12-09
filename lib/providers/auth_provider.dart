import 'package:flutter/foundation.dart';
import 'package:flutter_wisata_candi_2627_51/services/preferences_service.dart';

class AuthProvider extends ChangeNotifier {
  bool _isSignedIn = false;
  String _username = '';
  String _fullName = '';

  bool get isSignedIn => _isSignedIn;
  String get username => _username;
  String get fullName => _fullName;

  AuthProvider() {
    _restoreSession();
  }

  Future<void> _restoreSession() async {
    final signedIn = await PreferencesService.getBoolData('isSignIn') ?? false;
    if (!signedIn) return;

    _isSignedIn = true;
    _username = await PreferencesService.getStringData('username') ?? '';
    _fullName = await PreferencesService.getStringData('fullname') ?? '';
    notifyListeners();
  }

  Future<void> signIn(String fullName, String username) async {
    _isSignedIn = true;
    _fullName = fullName;
    _username = username;
    await PreferencesService.saveBoolData('isSignIn', true);
    notifyListeners();
  }

  Future<void> signOut() async {
    _isSignedIn = false;
    _fullName = '';
    _username = '';
    await PreferencesService.saveBoolData('isSignIn', false);
    notifyListeners();
  }
}