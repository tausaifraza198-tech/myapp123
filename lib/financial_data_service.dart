import 'dart:convert';
import 'package:http/http.dart' as http;

class FinancialDataService {
  final String _apiKey = 'YOUR_API_KEY'; // Replace with your actual API key
  final String _baseUrl = 'https://api.polygon.io/v2';

  Future<Map<String, dynamic>> getRealTimePrice(String ticker) async {
    final url = '$_baseUrl/aggs/ticker/$ticker/prev?adjusted=true';
    final response = await http.get(Uri.parse(url), headers: {
      'Authorization': 'Bearer $_apiKey',
    });

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load real-time price');
    }
  }
}
