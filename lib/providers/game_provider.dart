import 'package:flutter/foundation.dart';
import '../core/database_helper.dart';
import 'auth_provider.dart';

class GameProvider extends ChangeNotifier {
  final AuthProvider authProvider;

  GameProvider(this.authProvider);

  String getLevelName(int level) {
    switch (level) {
      case 1:
        return 'Boot Phase';
      case 2:
        return 'Debug Phase';
      case 3:
        return 'Optimize Phase';
      case 4:
        return 'Upgrade Phase';
      default:
        return 'Max Level System';
    }
  }

  int getPointsRequiredForNextLevel(int currentLevel) {
    return currentLevel * 100;
  }

  Future<bool> addStabilityPoints(int points) async {
    final user = authProvider.currentUser;
    if (user == null) return false;

    int newPoints = user.stabilityPoints + points;
    int currentLevel = user.level;
    bool leveledUp = false;

    int pointsForNextLevel = getPointsRequiredForNextLevel(currentLevel);

    if (newPoints >= pointsForNextLevel) {
      newPoints -= pointsForNextLevel;
      currentLevel++;
      leveledUp = true;
    }

    final updatedUser = user.copyWith(
      stabilityPoints: newPoints,
      level: currentLevel,
    );

    await DatabaseHelper.instance.updateUser(updatedUser);
    authProvider.updateCurrentUser(updatedUser);

    return leveledUp;
  }
}
