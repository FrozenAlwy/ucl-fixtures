import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/football_match.dart';

class FootballApiService {
  // ESPN public scoreboard: needs no token and accepts browser requests.
  static const String _url =
      'https://site.api.espn.com/apis/site/v2/sports/soccer/uefa.champions/scoreboard';

  Future<List<FootballMatch>> fetchUpcomingMatches() async {
    final now = DateTime.now();
    final matches = <String, FootballMatch>{};

    // A season spans two calendar years.
    for (final year in [now.year, now.year + 1]) {
      final response = await http
          .get(Uri.parse('$_url?dates=$year&limit=500'))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode != 200) {
        throw Exception('API error: ${response.statusCode}');
      }

      final data = json.decode(utf8.decode(response.bodyBytes));
      for (final item in (data['events'] as List? ?? [])) {
        final match = FootballMatch.fromApi(item as Map<String, dynamic>);
        if (match.kickoff.isAfter(now)) matches[match.id] = match;
      }
    }

    return matches.values.toList()
      ..sort((a, b) => a.kickoff.compareTo(b.kickoff));
  }
}
