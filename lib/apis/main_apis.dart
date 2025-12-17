import 'dart:convert';
import 'dart:developer';
import 'package:flutter/foundation.dart';
import 'package:get_storage/get_storage.dart';
import 'package:http/http.dart' as http;
import '../components/constants.dart';

class ApiBasehandler {

  static Future countries_data() async {
    var url = Uri.parse('https://countriesnow.space/api/v0.1/countries/population/cities');
    http.Response response = await http.get(
      url,
      headers: {"content-type": "application/json"},
    );
    Map<String, dynamic> parseCountries(String responseBody) {
      return jsonDecode(responseBody);
    }
    try {
      if (response.statusCode == 200) {
        String data = utf8.decode(response.bodyBytes);
        var decodedData = await compute(parseCountries, data);
        return decodedData;
      } else {
        return 'failed';
      }
    } catch (e) {
      return 'failed';
    }
  }

  static Future photos_data() async {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/photos');
    http.Response response = await http.get(
      url,
      headers: {"content-type": "application/json"},
    );

    try {
      if (response.statusCode == 200) {
        String data = utf8.decode(response.bodyBytes);
        var decodedData = jsonDecode(data);
        return decodedData;
      } else {
        return 'failed';
      }
    } catch (e) {
      return 'failed';
    }
  }
}