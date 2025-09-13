import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class AuthService {
  static const String _userKey = 'current_user';
  User? _currentUser;

  User? get currentUser => _currentUser;

  Future<bool> login(String username, String password) async {
    if (!_validatePassword(username, password)) {
      throw Exception('Invalid username or password');
    }

    _currentUser = _getUserByUsername(username);
    await _saveUser(_currentUser!);
    return true;
  }

  bool _validatePassword(String username, String password) {
    final validCredentials = {
      'league': 'password',
      'team': 'password',
      'admin': 'password',
    };

    return validCredentials[username] == password;
  }

  User _getUserByUsername(String username) {
    switch (username) {
      case 'league':
        return const User(
          id: '1',
          username: 'league',
          name: 'League Administrator',
          userType: UserType.league,
        );
      case 'team':
        return const User(
          id: '2',
          username: 'team',
          name: 'Team Manager',
          userType: UserType.team,
          teamId: 'team1',
          teamName: 'Atlanta Vibe',
        );
      case 'admin':
        return const User(
          id: '3',
          username: 'admin',
          name: 'System Administrator',
          userType: UserType.admin,
        );
      default:
        throw Exception('User not found');
    }
  }

  Future<void> logout() async {
    _currentUser = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  Future<bool> isLoggedIn() async {
    if (_currentUser != null) return true;
    
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    
    if (userJson != null) {
      try {
        _currentUser = User.fromJson(
          Map<String, dynamic>.from(
            // In a real app, you'd use proper JSON parsing
            {},
          ),
        );
        return true;
      } catch (e) {
        await prefs.remove(_userKey);
      }
    }
    
    return false;
  }

  Future<void> _saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userKey, user.toJson().toString());
  }
}