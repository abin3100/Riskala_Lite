import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  Future<Map<String, dynamic>> login(String email, String password) async {
    try {
      // In a real app we'd call the API:
      // final response = await _apiService.post(AppConstants.loginEndpoint, {'email': email, 'password': password});
      // if (response.statusCode == 200) { ... }
      
      // Mocking successful login for UI building purposes
      await Future.delayed(const Duration(seconds: 1));
      if (email.isNotEmpty && password.isNotEmpty) {
        return {
          'success': true,
          'token': 'mock-jwt-token-12345',
          'user': {'id': 1, 'name': 'Riskala User', 'email': email}
        };
      }
      return {'success': false, 'message': 'Invalid credentials'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }
}
