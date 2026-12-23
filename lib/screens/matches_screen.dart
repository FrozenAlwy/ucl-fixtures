import 'package:flutter/material.dart';

import '../models/football_match.dart';
import '../services/auth_service.dart';
import '../services/favorites_service.dart';
import '../services/football_api_service.dart';
import '../widgets/match_card.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({super.key});

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen> {
  final _auth = AuthService();
  final _favorites = FavoritesService();
  final _api = FootballApiService();

  late Future<List<FootballMatch>> _matches;
  late final String _userId;
  late final Stream<List<FootballMatch>> _favoriteStream;
  bool _bigTeamsOnly = false;

  @override
  void initState() {
    super.initState();
    _userId = _auth.currentUser!.uid;
    _favoriteStream = _favorites.watch(_userId);
    _matches = _api.fetchUpcomingMatches();
  }

  void _reload() {
    setState(() {
      _matches = _api.fetchUpcomingMatches();
    });
  }

  Future<void> _toggleFavorite(FootballMatch match, bool isFavorite) async {
    try {
      if (isFavorite) {
        await _favorites.remove(_userId, match.id);
      } else {
        await _favorites.add(_userId, match);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('Database error: $e')));
    }
  }

  Widget _list(List<FootballMatch> matches, Set<String> favoriteIds) {
    if (matches.isEmpty) {
      return const Center(child: Text('No matches to show.'));
    }
    return ListView.builder(
      itemCount: matches.length,
      itemBuilder: (_, index) {
        final match = matches[index];
        final isFavorite = favoriteIds.contains(match.id);
        return MatchCard(
          match: match,
          isFavorite: isFavorite,
          onFavorite: () => _toggleFavorite(match, isFavorite),
        );
      },
    );
  }

  Widget _upcoming(Set<String> favoriteIds) {
    return Column(
      children: [
        SwitchListTile(
          title: const Text('Big teams only'),
          value: _bigTeamsOnly,
          onChanged: (value) => setState(() => _bigTeamsOnly = value),
        ),
        Expanded(
          child: FutureBuilder<List<FootballMatch>>(
            future: _matches,
            builder: (context, snapshot) {
              if (snapshot.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('${snapshot.error}', textAlign: TextAlign.center),
                      TextButton(onPressed: _reload, child: const Text('Retry')),
                    ],
                  ),
                );
              }
              final all = snapshot.data ?? [];
              final shown = _bigTeamsOnly
                  ? all.where((match) => match.hasBigTeam).toList()
                  : all;
              return _list(shown, favoriteIds);
            },
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: StreamBuilder<List<FootballMatch>>(
        stream: _favoriteStream,
        builder: (context, snapshot) {
          final favorites = snapshot.data ?? [];
          final favoriteIds = favorites.map((match) => match.id).toSet();
          return Scaffold(
            appBar: AppBar(
              title: const Text('Champions League'),
              actions: [
                IconButton(icon: const Icon(Icons.refresh), onPressed: _reload),
                IconButton(
                  icon: const Icon(Icons.logout),
                  onPressed: _auth.logout,
                ),
              ],
              bottom: const TabBar(
                tabs: [Tab(text: 'Upcoming'), Tab(text: 'Favorites')],
              ),
            ),
            body: TabBarView(
              children: [
                _upcoming(favoriteIds),
                snapshot.hasError
                    ? Center(child: Text('Database error: ${snapshot.error}'))
                    : _list(favorites, favoriteIds),
              ],
            ),
          );
        },
      ),
    );
  }
}
