import 'dart:convert';
import 'package:http/http.dart' as http;

class HttpClient {
  static const String _baseUrl = 'https://api-url.com';

  static Future<Map<String, dynamic>> get(String endpint) async{
    final response = await http.get(Uri.parse('$_baseUrl/$endpint'));
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> post(String endpint, dynamic data) async{
    final response = await http.post(
      Uri.parse('$_baseUrl/$endpint'),
      headers: {'content-type': 'applicatio/json'},
      body: json.encode(data)
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> put(String endpint, dynamic data) async{
    final response = await http.put(
      Uri.parse('$_baseUrl/$endpint'),
      headers: {'content-type': 'applicatio/json'},
      body: json.encode(data)
    );
    return _handleResponse(response);
  }

  static Future<Map<String, dynamic>> delete(String endpint) async{
    final response = await http.delete(Uri.parse('$_baseUrl/$endpint'));
    return _handleResponse(response);
  }

  static Map<String, dynamic> _handleResponse(http.Response response){
    if(response.statusCode == 200){
      return json.decode(response.body);
    }else{
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  }
}