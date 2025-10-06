class Logger {
  static void log(String message) {
    // Later you can plug Firebase Crashlytics here
    // ignore: avoid_print
    print("🟢 $message");
  }
}
