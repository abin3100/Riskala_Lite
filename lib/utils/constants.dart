class AppConstants {
  // Set the base URL for the Laravel API
  // Use 10.0.2.2 for Android emulator pointing to localhost
  static const String apiBaseUrl = 'http://10.0.2.2:8000/api';
  
  static const String loginEndpoint = '/login';
  static const String registerEndpoint = '/register';
  static const String stressCheckinEndpoint = '/stress-checkin';
  static const String reportEndpoint = '/reports';
}
