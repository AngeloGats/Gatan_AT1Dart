import '../services/api_service.dart';
import '../services/logger_service.dart';

class MyController {
  MyController(this._apiService, this._loggerService);

  final ApiService _apiService;
  final LoggerService _loggerService;

  String greet(String name) {
    _loggerService.log('Preparing greeting for "$name"');
    final data = _apiService.fetchData(name);
    return 'Hello, $name! $data';
  }
}
