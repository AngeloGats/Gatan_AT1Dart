class LoggerService {
  LoggerService();

  void log(String message) {
    // Simple console logger for the command-line app.
    print('[LoggerService] $message');
  }
}
