import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/app_constants.dart';
import '../models/person_model.dart';
import '../models/person_detail_model.dart';

class PeopleService {
  static final PeopleService _instance = PeopleService._internal();
  factory PeopleService() => _instance;
  PeopleService._internal();

  Map<String, String> get _headers => {
        'Authorization': 'Bearer ${AppConstants.readAccessToken}',
        'Content-Type': 'application/json;charset=utf-8',
      };

  Future<PopularPeopleResponse> getPopularPeople({int page = 1}) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}/person/popular?api_key=${AppConstants.apiKey}&page=$page',
    );

    final response = await http.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return PopularPeopleResponse.fromJson(json);
    } else {
      throw Exception('Failed to load popular people: ${response.statusCode}');
    }
  }

  Future<PersonDetail> getPersonDetail(int personId) async {
    final uri = Uri.parse(
      '${AppConstants.baseUrl}/person/$personId?api_key=${AppConstants.apiKey}',
    );

    final response = await http.get(uri, headers: _headers);

    if (response.statusCode == 200) {
      final json = jsonDecode(response.body);
      return PersonDetail.fromJson(json);
    } else {
      throw Exception('Failed to load person detail: ${response.statusCode}');
    }
  }
}
