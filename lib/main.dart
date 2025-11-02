import 'package:flutter/material.dart';
import 'templates/bottomnavigations.dart';
import 'components/favorite.dart';
import 'components/detailteam.dart';
import 'model/kumpulanteam.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Team Sepakbola Terbesar Dunia',
      theme: ThemeData(primarySwatch: Colors.blue, useMaterial3: false),
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/favorite': (context) => const Favorite(),
        '/detailteam': (context) {
          final FootballTeam team =
              ModalRoute.of(context)!.settings.arguments as FootballTeam;
          return DetailTeam(team: team);
        },
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Team Terbaik Dunia')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat Datang di Aplikasi Team Sepakbola',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: footballTeams.length,
                itemBuilder: (context, index) {
                  final team = footballTeams[index];
                  return _buildTeamCard(context, team);
                },
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // Navigate to view all teams
                Navigator.pushNamed(context, '/favorite');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              child: const Text('LIHAT SEMUA TIM'),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigations(currentIndex: 0),
    );
  }

  Widget _buildTeamCard(BuildContext context, FootballTeam team) {
    return Card(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: const Icon(Icons.sports_soccer),
            title: Text(team.name),
            subtitle: Text(team.location),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              team.description,
              style: TextStyle(color: Colors.black54),
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 16.0,
              vertical: 8.0,
            ),
            child: Image.asset(
              team.imageAsset,
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  height: 150,
                  color: Colors.grey[300],
                  child: const Icon(Icons.error),
                );
              },
            ),
          ),
          ButtonBar(
            alignment: MainAxisAlignment.start,
            children: [
              TextButton(
                onPressed: () {
                  // Navigate to detail page
                  Navigator.pushNamed(context, '/detailteam', arguments: team);
                },
                child: const Text('LIHAT DETAIL'),
              ),
              TextButton(
                onPressed: () {
                  // Add to favorite
                },
                child: const Text('FAVORIT'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
