/* Qias sir:
i can do better than this but the situation that we face is not simple or easy to handle 
so i will try to be better on next time 
*/

import 'classes.dart';

void main() {
  Game game = Game();

  // Create Team 1
  print("Create Team 1:");
  Team team1 = game.createTeam();

  // Create Team 2
  print("Create Team 2:");
  Team team2 = game.createTeam();

  // Create Stadium
  Stadium stadium = game.createStadium();
  print(
    "Stadium Name: ${stadium.name}, Location: ${stadium.location}, Capacity: ${stadium.capacity}",
  );

  // Start the game simulation

  game.simulateMatch(team1, team2);
}
