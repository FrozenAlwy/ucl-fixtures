import 'package:flutter/material.dart';

import '../models/football_match.dart';

class MatchCard extends StatelessWidget {
  const MatchCard({
    super.key,
    required this.match,
    required this.isFavorite,
    required this.onFavorite,
  });

  final FootballMatch match;
  final bool isFavorite;
  final VoidCallback onFavorite;

  String get _date {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    final d = match.kickoff;
    String two(int n) => n.toString().padLeft(2, '0');
    return '${d.day} ${months[d.month - 1]} ${d.year}  •  ${two(d.hour)}:${two(d.minute)}';
  }

  Widget _team(String name, String crest) {
    return Expanded(
      child: Column(
        children: [
          SizedBox(
            width: 56,
            height: 56,
            // Show an icon if the crest fails to load.
            child: Image.network(
              crest,
              errorBuilder: (_, __, ___) =>
                  const Icon(Icons.sports_soccer, size: 40),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Card(
          color: const Color(0xFF182060),
          margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    const SizedBox(width: 48),
                    Expanded(
                      child: Text(
                        _date,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ),
                    IconButton(
                      icon: Icon(isFavorite ? Icons.star : Icons.star_border),
                      color: Colors.amber,
                      onPressed: onFavorite,
                    ),
                  ],
                ),
                Row(
                  children: [
                    _team(match.homeTeam, match.homeCrest),
                    const Text(
                      'VS',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.amber,
                      ),
                    ),
                    _team(match.awayTeam, match.awayCrest),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
