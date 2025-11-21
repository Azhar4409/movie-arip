import 'dart:convert';
import 'package:http/http.dart' as http;

class MovieService {
  static const String _apiKey = '584779bb';
  static const String _baseUrl = 'http://www.omdbapi.com/';

  Future<List<Map<String, dynamic>>> searchMovies(String query) async {
    final url = Uri.parse('$_baseUrl?s=$query&apikey=$_apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['Response'] == 'True') {
        return List<Map<String, dynamic>>.from(data['Search']);
      } else {
        throw Exception(data['Error']);
      }
    } else {
      throw Exception('Failed to load movies');
    }
  }

  Future<Map<String, dynamic>> getMovieDetails(String imdbId) async {
    final url = Uri.parse('$_baseUrl?i=$imdbId&apikey=$_apiKey');
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data['Response'] == 'True') {
        return data;
      } else {
        throw Exception(data['Error']);
      }
    } else {
      throw Exception('Failed to load movie details');
    }
  }
}
