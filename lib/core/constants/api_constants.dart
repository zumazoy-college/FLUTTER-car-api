import 'package:flutter_dotenv/flutter_dotenv.dart';

class ApiConstants {
  static String get apiKey => dotenv.env['X-Api-Key']!;
  static const String baseUrl = 'https://api.api-ninjas.com/v1';
  static const String carsEndpoint = '/cars';
}
