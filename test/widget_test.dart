import 'package:flutter_test/flutter_test.dart';
import 'package:student_hub/models/football_match.dart';

void main() {
  test('FootballMatch reads the API response', () {
    final match = FootballMatch.fromApi({
      'id': '1',
      'date': '2027-01-20T20:00Z',
      'competitions': [
        {
          'competitors': [
            {'homeAway': 'home', 'team': {'displayName': 'Real Madrid'}},
            {'homeAway': 'away', 'team': {'displayName': 'Monaco'}},
          ],
        },
      ],
    });

    expect(match.homeTeam, 'Real Madrid');
    expect(match.hasBigTeam, isTrue);
  });
}
