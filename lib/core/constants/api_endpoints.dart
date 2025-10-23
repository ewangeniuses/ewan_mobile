class ApiEndpoints {
  // static const String URL = "http://10.0.2.2:8000"; // for Android emulator
  static const String URL = "https://portal.ewan-geniuses.com"; // for Android emulator
  static const String baseUrl = "$URL/api"; // replace with Laravel endpoint

  // Auth
  static const String login = "$baseUrl/auth/login";
  static const String register = "$baseUrl/auth/register";
  static const String verify = "$baseUrl/auth/verify";
  static const String sendCode = "$baseUrl/auth/reset-password";
  static const String logout = "$baseUrl/auth/logout";
  static const String getUser = "$baseUrl/auth/user/details";
  static const String updateProfile = "$baseUrl/profile/profile/update";

  // Subjets
  static const String getubjects = "$baseUrl/subjects";

  // teachers
  static const String getTeachers = "$baseUrl/teachers";
}
