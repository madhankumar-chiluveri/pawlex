class AppConstants {
  static const String appName = 'Pawlex';

  // SharedPreferences Keys
  static const String keyAuthToken = 'auth_token';
  static const String keyUserProfile = 'user_profile_json';
  static const String keyThemeMode = 'theme_mode';
  static const String keyLanguageCode = 'language_code';

  // Mock API Endpoints
  static const String baseUrl = 'https://api.pawlex.petcare/v1';
  
  static const String sendOtpEndpoint = '/auth/send-otp';
  static const String verifyOtpEndpoint = '/auth/verify-otp';
  static const String registerEndpoint = '/auth/register';
  static const String logoutEndpoint = '/auth/logout';
  
  static const String parentHistoryEndpoint = '/parent/history';
  static const String parentAddPetEndpoint = '/parent/add-pet';
  static const String parentBookVisitEndpoint = '/parent/book-visit';
  static const String caretakerScheduleEndpoint = '/caretaker/schedule';
  static const String caretakerChecklistEndpoint = '/caretaker/checklist';
  static const String caretakerClaimJobEndpoint = '/caretaker/claim-job';
  static const String adminClientsEndpoint = '/admin/clients';
  static const String adminCaretakersEndpoint = '/admin/caretakers';
  static const String adminAddVisitEndpoint = '/admin/add-visit';
  static const String adminAssignCaretakerEndpoint = '/admin/assign-caretaker';
}
