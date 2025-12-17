import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class CommonApiService {
  // common GET method ---------------------------------------------

  static Future<dynamic> getRequest(String url, {String? bearerToken}) async {
    if (kDebugMode) {
      print(url.toString());
    }

    // Add headers
    final headers = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    
    if (bearerToken != null && bearerToken.isNotEmpty) {
      // Try Bearer token format first (standard)
      headers['Authorization'] = 'Bearer $bearerToken';
      if (kDebugMode) {
        // log('Authorization Header: Bearer $bearerToken');
        // log('Full Token: $bearerToken');
        // log('Token Length: ${bearerToken.length}');
      }
    }
    
    if (kDebugMode) {
      // log('Request Headers: $headers');
    }
    
    final response = await http.get(Uri.parse(url), headers: headers);
    final String decodedBody = utf8.decode(response.bodyBytes);
    
    if (kDebugMode) {
      log('Response Status: ${response.statusCode}');
      // log('Response Body: $decodedBody');
    }
    
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(decodedBody); // Can be List or Map
    } else {
      throw Exception('GET request failed: $decodedBody');
    }
  }
}
