class FootballTeam {
  final String name;
  final String location;
  final String description;
  final String championsLeague;
  final String domesticLeague;
  final String imageAsset;
  final List<String> imageUrls;

  const FootballTeam({
    required this.name,
    required this.location,
    required this.description,
    required this.championsLeague,
    required this.domesticLeague,
    required this.imageAsset,
    required this.imageUrls,
  });
}

const List<FootballTeam> footballTeams = [
  FootballTeam(
    name: 'AC Milan',
    location: 'Milan, Italia',
    description:
        'AC Milan adalah klub tersukses ke-4 di dunia dengan 18 gelar resmi UEFA dan FIFA. Klub ini telah memenangkan 7 Liga Champions dan 19 gelar Serie A.',
    championsLeague: '7',
    domesticLeague: '19',
    imageAsset: 'assets/images/acmilan.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/d/db/Sala_Trofei_Casa_Milan.jpg/640px-Sala_Trofei_Casa_Milan.jpg',
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/AC_Milan_team_celebrate.jpg/640px-AC_Milan_team_celebrate.jpg',
    ],
  ),
  FootballTeam(
    name: 'FC Barcelona',
    location: 'Barcelona, Spain',
    description:
        'FC Barcelona memiliki 27 gelar La Liga, 5 Liga Champions, dan menjadi klub Spanyol pertama yang meraih treble pada 2009.',
    championsLeague: '5',
    domesticLeague: '27',
    imageAsset: 'assets/images/barcelona.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/8/84/FC_Barcelona_Team_2%2C_2011.jpg/640px-FC_Barcelona_Team_2%2C_2011.jpg',
    ],
  ),
  FootballTeam(
    name: 'Real Madrid',
    location: 'Madrid, Spain',
    description:
        'Real Madrid memegang rekor 15 gelar Liga Champions dan 36 gelar La Liga, menjadikannya salah satu klub tersukses di dunia.',
    championsLeague: '15',
    domesticLeague: '36',
    imageAsset: 'assets/images/realmadrid.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5a/Real2007.jpg/640px-Real2007.jpg',
    ],
  ),
  FootballTeam(
    name: 'Bayern Munich',
    location: 'Munich, Germany',
    description:
        'Bayern Munich telah memenangkan 6 Liga Champions dan 34 gelar Bundesliga, mendominasi sepak bola Jerman dalam beberapa dekade terakhir.',
    championsLeague: '6',
    domesticLeague: '34',
    imageAsset: 'assets/images/bayer.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3c/Bayern_hattrick_champions_league_trophies.jpg/640px-Bayern_hattrick_champions_league_trophies.jpg',
    ],
  ),
  FootballTeam(
    name: 'Chelsea FC',
    location: 'London, England',
    description:
        'Chelsea telah memenangkan 2 gelar Liga Premier dan 2 Liga Champions, dengan kesuksesan besar dalam 25 tahun terakhir.',
    championsLeague: '2',
    domesticLeague: '6',
    imageAsset: 'assets/images/chelsea.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/0/0c/Chelsea_Champions_League_Winners_2012.jpg/640px-Chelsea_Champions_League_Winners_2012.jpg',
    ],
  ),
  FootballTeam(
    name: 'Juventus',
    location: 'Turin, Italy',
    description:
        'Juventus adalah klub dengan penggemar terbanyak di Italia, telah memenangkan 2 Liga Champions dan 36 gelar Serie A.',
    championsLeague: '2',
    domesticLeague: '36',
    imageAsset: 'assets/images/juve.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/6/6e/Juventus_FC_2012-2013_players_%28Shakthar_Donetsk_-_Juventus%29.jpg/640px-Juventus_FC_2012-2013_players_%28Shakthar_Donetsk_-_Juventus%29.jpg',
    ],
  ),
  FootballTeam(
    name: 'Liverpool',
    location: 'Liverpool, England',
    description:
        'Liverpool memiliki 6 gelar Liga Champions dan 20 gelar liga Inggris, dengan basis penggemar yang besar di seluruh dunia.',
    championsLeague: '6',
    domesticLeague: '20',
    imageAsset: 'assets/images/liverpool.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/4/4a/Liverpool_1892-1893.jpg/640px-Liverpool_1892-1893.jpg',
    ],
  ),
  FootballTeam(
    name: 'Manchester United',
    location: 'Manchester, England',
    description:
        'Manchester United memegang rekor 20 gelar liga Inggris dan 3 Liga Champions, termasuk treble pada 1999.',
    championsLeague: '3',
    domesticLeague: '20',
    imageAsset: 'assets/images/munited.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/9/9a/ManUnited1905-1906.jpg/640px-ManUnited1905-1906.jpg',
    ],
  ),
  FootballTeam(
    name: 'Paris Saint-Germain',
    location: 'Paris, France',
    description:
        'PSG telah mendominasi sepak bola Prancis dengan banyak gelar domestik dan terus berusaha meraih kesuksesan di Eropa.',
    championsLeague: '1',
    domesticLeague: '11',
    imageAsset: 'assets/images/psg.png',
    imageUrls: [
      'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5d/Kiev-PSG_%285%29.jpg/640px-Kiev-PSG_%285%29.jpg',
    ],
  ),
];
