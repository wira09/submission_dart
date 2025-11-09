import 'package:flutter/material.dart';
// import bottom
import '../templates/bottomnavigations.dart';
import '../model/kumpulan_team.dart';
import 'team_card.dart';

class Favorite extends StatelessWidget {
  const Favorite({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Tim')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Semua Tim Sepakbola Tersukses',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: footballTeams.length,
                itemBuilder: (context, index) {
                  final team = footballTeams[index];
                  return TeamCard(team: team);
                },
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const BottomNavigations(currentIndex: 1),
    );
  }
}
