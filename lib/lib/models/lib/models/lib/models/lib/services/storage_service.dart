import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/exercise_log.dart';
import '../models/friend_challenge.dart';
import '../models/workout_log.dart';

class SaiyanAppStateData {
  final int months;
  final bool focusEnabled;
  final String dnsStatus;
  final List<WorkoutLog> workoutLogs;
  final List<ExerciseItem> exercises;
  final List<FriendChallenge> friends;

  const SaiyanAppStateData({
    required this.months,
    required this.focusEnabled,
    required this.dnsStatus,
    required this.workoutLogs,
    required this.exercises,
    required this.friends,
  });
}

class StorageService {
  static const _keyMonths = 'saiyanlock_months_v1';
  static const _keyFocus = 'saiyanlock_focus_v1';
  static const _keyDns = 'saiyanlock_dns_status_v1';
  static const _keyLogs = 'saiyanlock_logs_v1';
  static const _keyExercises = 'saiyanlock_exercises_v1';
  static const _keyFriends = 'saiyanlock_friends_v1';

  Future<SaiyanAppStateData> load() async {
    final prefs = await SharedPreferences.getInstance();

    final months = prefs.getInt(_keyMonths) ?? 0;
    final focusEnabled = prefs.getBool(_keyFocus) ?? false;
    final dnsStatus = prefs.getString(_keyDns) ?? 'da_verificare';

    List<WorkoutLog> logs = [];
    final rawLogs = prefs.getString(_keyLogs);
    if (rawLogs != null && rawLogs.isNotEmpty) {
      final decoded = jsonDecode(rawLogs) as List<dynamic>;
      logs = decoded
          .map((e) => WorkoutLog.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    List<ExerciseItem> exercises = [];
    final rawExercises = prefs.getString(_keyExercises);
    if (rawExercises != null && rawExercises.isNotEmpty) {
      final decoded = jsonDecode(rawExercises) as List<dynamic>;
      exercises = decoded
          .map((e) => ExerciseItem.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      exercises = [
        ExerciseItem(
          id: 'ex_1',
          name: 'Squat bilanciere',
          muscle: 'Gambe',
          sets: 4,
          reps: 8,
          kg: 80,
        ),
        ExerciseItem(
          id: 'ex_2',
          name: 'Panca piana',
          muscle: 'Petto',
          sets: 4,
          reps: 8,
          kg: 65,
        ),
        ExerciseItem(
          id: 'ex_3',
          name: 'Rematore bilanciere',
          muscle: 'Dorso',
          sets: 4,
          reps: 10,
          kg: 60,
        ),
      ];
    }

    List<FriendChallenge> friends = [];
    final rawFriends = prefs.getString(_keyFriends);
    if (rawFriends != null && rawFriends.isNotEmpty) {
      final decoded = jsonDecode(rawFriends) as List<dynamic>;
      friends = decoded
          .map((e) => FriendChallenge.fromJson(e as Map<String, dynamic>))
          .toList();
    } else {
      friends = [
        const FriendChallenge(
          id: 'fr_1',
          name: 'Vegeta_99',
          form: 'Super Saiyan',
          challengeText: '30 giorni senza saltare allenamenti: 24/30',
          progressPercent: 80,
        ),
        const FriendChallenge(
          id: 'fr_2',
          name: 'Gohan_Focus',
          form: 'Super Saiyan 2',
          challengeText: 'Zero social nelle ore di studio/lavoro: 18/21',
          progressPercent: 86,
        ),
      ];
    }

    return SaiyanAppStateData(
      months: months,
      focusEnabled: focusEnabled,
      dnsStatus: dnsStatus,
      workoutLogs: logs,
      exercises: exercises,
      friends: friends,
    );
  }

  Future<void> save(SaiyanAppStateData data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_keyMonths, data.months);
    await prefs.setBool(_keyFocus, data.focusEnabled);
    await prefs.setString(_keyDns, data.dnsStatus);
    await prefs.setString(
      _keyLogs,
      jsonEncode(data.workoutLogs.map((e) => e.toJson()).toList()),
    );
    await prefs.setString(
      _keyExercises,
      jsonEncode(data.exercises.map((e) => e.toJson()).toList()),
    );
    await prefs.setString(
      _keyFriends,
      jsonEncode(data.friends.map((e) => e.toJson()).toList()),
    );
  }
}
