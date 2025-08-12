import 'dart:io';
import 'dart:math';

Map<String, dynamic> stadiumList = {
  'Camp Nou': {'capacity': 99354, 'location': 'Barcelona'},
  'Santiago Bernabéu': {'capacity': 81044, 'location': 'Madrid'},
  'Old Trafford': {'capacity': 74140, 'location': 'Manchester'},
  'Wembley Stadium': {'capacity': 90000, 'location': 'London'},
  'San Siro': {'capacity': 80018, 'location': 'Milan'},
};

Map<String, Map<String, int>> payoffMatrix = {
  'Offensive': {
    'Offensive': 7,
    'Defensive': 5,
    'Balanced': 6,
    'Counter-Attack': 8,
  },
  'Defensive': {
    'Offensive': 5,
    'Defensive': 10,
    'Balanced': 7,
    'Counter-Attack': 4,
  },
  'Balanced': {
    'Offensive': 6,
    'Defensive': 7,
    'Balanced': 7,
    'Counter-Attack': 6,
  },
  'Counter-Attack': {
    'Offensive': 8,
    'Defensive': 4,
    'Balanced': 6,
    'Counter-Attack': 7,
  },
};

List<String> strategies = [
  'Offensive',
  'Defensive',
  'Balanced',
  'Counter-Attack',
  'Pressing',
  'Park-the-Bus',
];

class Player {
  static int _idCounter = 0;
  final int _id;
  String _name;
  String _position;
  int _power;
  int _age;
  String _nationality;

  Player({
    required int age,
    required String name,
    required String nationality,
    required String position,
  }) : _id = ++_idCounter,
       _age = age,
       _name = name,
       _nationality = nationality,
       _position = position,
       _power = Random().nextInt(51) + 50;
}

class Trainer {
  String _name;
  int _experience;

  Trainer({required String name})
    : _name = name,
      _experience = Random().nextInt(51) + 50;
}

class Team {
  String _teamName;
  Trainer _trainer;
  List<Player> _players;
  String _teamColor;
  String _strategy;

  Team({
    required String teamName,
    required Trainer trainer,
    required List<Player> players,
    required String teamColor,
    required String strategy,
  }) : _players = players,
       _teamColor = teamColor,
       _teamName = teamName,
       _trainer = trainer,
       _strategy = strategy;

  Trainer get trainer => _trainer;
  List<Player> get getPlayers => _players;
  String get strategy => _strategy;
}

class Stadium {
  String _name;
  String _location;
  int _capacity;

  Stadium({
    required String name,
    required String location,
    required int capacity,
  }) : _capacity = capacity,
       _location = location,
       _name = name;

  set name(String newName) {
    if (newName.isNotEmpty) {
      _name = newName;
    }
  }

  String get name => _name;
  String get location => _location;
  int get capacity => _capacity;
}

class Game {
  String getStringInput(String input) {
    print(input);
    return stdin.readLineSync() ?? '';
  }

  int getIntInput(String input) {
    print(input);
    return int.parse(stdin.readLineSync() ?? '0');
  }

  Team createTeam() {
    String teamName = getStringInput("Enter team name : ");
    String trainerName = getStringInput("Enter trainer name :");
    print("Choose one of this strategies :");

    int i = 0;
    for (var s in strategies) {
      print('${++i} - $s');
    }
    int strategyInput = getIntInput('Enter the strategy number : ');
    var strategy = strategies[strategyInput - 1];

    Trainer trainer = Trainer(name: trainerName);

    int numberOfPlayers = getIntInput("Enter number of players:");

    List<Player> players = [];
    for (int i = 1; i <= numberOfPlayers; i++) {
      String playerName = getStringInput("Enter player $i name:");
      int playerAge = getIntInput("Enter player $i age:");
      String playerNationality = getStringInput("Enter player $i nationality:");
      String playerPosition = getStringInput("Enter player $i position:");

      Player player = Player(
        name: playerName,
        position: playerPosition,
        age: playerAge,
        nationality: playerNationality,
      );
      players.add(player);
    }

    String teamColor = getStringInput("Enter team color:");

    return Team(
      teamName: teamName,
      trainer: trainer,
      players: players,
      teamColor: teamColor,
      strategy: strategy,
    );
  }

  Stadium createStadium() {
    print('Choose the stadium name:');
    int i = 1;

    for (var stadium in stadiumList.keys) {
      print(
        '$i - $stadium (with ${stadiumList[stadium]['capacity']} capacity)',
      );
      i++;
    }

    int number = getIntInput("Enter the stadium number : ");

    String name = stadiumList.keys.elementAt(number - 1);

    if (stadiumList[name] != null) {
      return Stadium(
        name: name,
        location: stadiumList[name]['location'],
        capacity: stadiumList[name]['capacity'],
      );
    } else {
      print("Invalid stadium selection.");
      return Stadium(name: "Unknown", location: "Unknown", capacity: 0);
    }
  }

  int getStrategyBonus(String teamStrategy, String opponentStrategy) {
    return payoffMatrix[teamStrategy]?[opponentStrategy] ?? 0;
  }

  int calculateTotalPower(Team team, String opponentStrategy) {
    int totalPower = 0;

    for (var player in team.getPlayers) {
      totalPower += player._power;
    }

    totalPower += team.trainer._experience;

    totalPower += getStrategyBonus(team.strategy, opponentStrategy);

    totalPower += Random().nextInt(10);

    return totalPower;
  }

  void simulateMatch(Team team1, Team team2) {
    int team1Power = calculateTotalPower(team1, team2.strategy);
    int team2Power = calculateTotalPower(team2, team1.strategy);

    print("Team 1 Power: $team1Power");
    print("Team 2 Power: $team2Power");

    Random random = Random();
    if (random.nextBool()) {
      print("Goal by ${team1._teamName}!");
    }
    if (random.nextBool()) {
      print("Goal by ${team2._teamName}!");
    }
    if (team1Power > team2Power) {
      print("Goal by ${team1._teamName}!");
      print("${team1._teamName} wins!");
    } else if (team1Power < team2Power) {
      print("Goal by ${team2._teamName}!");
      print("${team2._teamName} wins!");
    } else {
      print("It's a draw!");
    }
  }
}
