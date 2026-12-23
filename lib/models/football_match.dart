import 'entity.dart';

class FootballMatch extends Entity {
  const FootballMatch({
    required String id,
    required this.homeTeam,
    required this.awayTeam,
    required this.kickoff,
    this.homeCrest = '',
    this.awayCrest = '',
  }) : super(id);

  final String homeTeam;
  final String awayTeam;
  final String homeCrest;
  final String awayCrest;
  final DateTime kickoff;

  static const List<String> _bigTeams = [
    'Real Madrid',
    'Barça',
    'Barcelona',
    'Atlético',
    'Manchester',
    'Liverpool',
    'Arsenal',
    'Chelsea',
    'Bayern',
    'Dortmund',
    'PSG',
    'Paris',
    'Inter',
    'Juventus',
    'Milan',
    'Napoli',
  ];

  bool get hasBigTeam => _bigTeams.any(
        (name) => homeTeam.contains(name) || awayTeam.contains(name),
      );

  /// Reads one event from the ESPN scoreboard response.
  factory FootballMatch.fromApi(Map<String, dynamic> json) {
    final teams = (json['competitions'][0]['competitors'] as List)
        .cast<Map<String, dynamic>>();
    Map<String, dynamic> team(String side) =>
        teams.firstWhere((t) => t['homeAway'] == side)['team']
            as Map<String, dynamic>;
    final home = team('home');
    final away = team('away');
    return FootballMatch(
      id: '${json['id']}',
      homeTeam: home['displayName'] ?? 'TBD',
      awayTeam: away['displayName'] ?? 'TBD',
      homeCrest: home['logo'] ?? '',
      awayCrest: away['logo'] ?? '',
      kickoff: DateTime.parse(json['date']).toLocal(),
    );
  }

  /// Reads one match saved in Firestore.
  factory FootballMatch.fromMap(String id, Map<String, dynamic> map) {
    return FootballMatch(
      id: id,
      homeTeam: map['homeTeam'] ?? '',
      awayTeam: map['awayTeam'] ?? '',
      homeCrest: map['homeCrest'] ?? '',
      awayCrest: map['awayCrest'] ?? '',
      kickoff: DateTime.parse(map['kickoff']).toLocal(),
    );
  }

  @override
  Map<String, dynamic> toMap() => {
        'homeTeam': homeTeam,
        'awayTeam': awayTeam,
        'homeCrest': homeCrest,
        'awayCrest': awayCrest,
        'kickoff': kickoff.toUtc().toIso8601String(),
      };
}
