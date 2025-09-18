import 'dart:developer';

import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:rental_app/models/response_model.dart';
import 'package:rental_app/web_services/http_request_client.dart';

class LocationService {
  LocationService._();

  static const String _apiKey = 'AIzaSyDV7Cx2IxjnWIDuUXoNB6975LT5CnDbniY';

  static final LocationService _instance = LocationService._();

  factory LocationService() {
    return _instance;
  }

  final HTTPRequestClient _client = HTTPRequestClient();

  Future<dynamic> fetchSuggestions(String query) async {
    final String url = 'https://maps.googleapis.com/maps/api/place/autocomplete/json?input=$query&key=$_apiKey&types=address';
    ResponseModel responseModel = await _client.customRequest(
      "GET",
      url: url,
    );
    log("fetchSuggestions  ============> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      List<String> suggestions = <String>[];
      if(responseModel.data["predictions"] is List) {
        for(var result in responseModel.data["predictions"]) {
          suggestions.add(result["description"]);
        }
      }
      return suggestions;
    } else {
      return responseModel.statusDescription;
    }
  }

  Future<dynamic> updateLocationFromSuggestion(String query) async {
    final String url = 'https://maps.googleapis.com/maps/api/geocode/json?address=$query&key=$_apiKey';
    ResponseModel responseModel = await _client.customRequest(
      "GET",
      url: url,
    );
    log("updateLocationFromSuggestion  ============> $responseModel");
    if (responseModel.statusCode >= 200 && responseModel.statusCode <= 230) {
      final location = responseModel.data['results'][0]['geometry']['location'];
      final latLng = LatLng(location['lat'], location['lng']);
      return latLng;
    } else {
      return responseModel.statusDescription;
    }
  }

}