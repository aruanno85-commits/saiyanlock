import 'package:flutter/material.dart';
import 'models/exercise_log.dart';
import 'models/friend_challenge.dart';
import 'models/transformation.dart';
import 'models/workout_log.dart';
import 'screens/calendar_screen.dart';
import 'screens/coach_screen.dart';
import 'screens/focus_screen.dart';
import 'screens/motivation_screen.dart';
import 'screens/social_screen.dart';
import 'screens/transformations_screen.dart';
import 'screens/workout_screen.dart';
import 'services/storage_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SaiyanLockApp());
}

class SaiyanLockApp extends StatelessWidget {
  const SaiyanLockApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SaiyanLock',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF090B10),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFF97316),
          secondary: Color(0xFF38BDF8),
        ),
      ),
      home: const SaiyanLockHome(),
    );
  }
}

class SaiyanLockHome extends StatefulWidget {
  const SaiyanLockHome({super.key});

  @override
  State<SaiyanLockHome> createState() => _SaiyanLockHomeState();
}

class _SaiyanLockHomeState extends State<SaiyanLockHome> {
  final StorageService _storage = StorageService();
  bool _loading = true;
  int _navIndex = 0;

  int _months = 0;
  bool _focusEnabled = false;
  String _dnsStatus = 'da_verificare';
  List<WorkoutLog> _logs = [];
  List<ExerciseItem> _exercises = [];
  List<FriendChallenge> _friends = [];

  @override
  void initState() {
    super.initState();
    _loadState();
  }

  Future<void> _loadState() async {
    final data = await _storage.load();
    if (!mounted) return;
    setState(() {
      _months = data.months;
      _focusEnabled = data.focusEnabled;
      _dnsStatus = data.dnsStatus;
      _logs = data.workoutLogs;
      _exercises = data.exercises;
      _friends = data.friends;
      _loading = false;
    });
  }

  Future<void> _persist() async {
    await _storage.save(
      SaiyanAppStateData(
        months: _months,
        focusEnabled: _focusEnabled,
        dnsStatus: _dnsStatus,
        workoutLogs: _logs,
        exercises: _exercises,
        friends: _friends,
      ),
    );
  }

  bool get _trainedToday {
    final now = DateTime.now();
    return _logs.any((l) =>
        l.dateTime.year == now.year &&
        l.dateTime.month == now.month &&
        l.dateTime.day == now.day);
  }

  DateTime _targetDateForNextStage(TransformationStage next) {
    final monthsLeft = (next.requiredMonths - _months).clamp(0, 120);
    return DateTime.now().add(Duration(days: monthsLeft * 30));
  }

  Future<void> _openQuickLogDialog() async {
    double intensity = 8;
    int duration = 60;
    String muscle = 'Gambe';

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: const Color(0xFF131722),
          title: const Text('Registra allenamento'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                value: muscle,
                decoration: const InputDecoration(labelText: 'Gruppo muscolare'),
                items: const [
                  DropdownMenuItem(value: 'Petto', child: Text('Petto')),
                  DropdownMenuItem(value: 'Dorso', child: Text('Dorso')),
                  DropdownMenuItem(value: 'Gambe', child: Text('Gambe')),
                  DropdownMenuItem(value: 'Spalle', child: Text('Spalle')),
                  DropdownMenuItem(value: 'Braccia', child: Text('Braccia')),
                ],
                onChanged: (v) => setLocal(() => muscle = v ?? 'Gambe'),
              ),
              const SizedBox(height: 12),
              Text('Intensità percepita: ${intensity.round()}/10'),
              Slider(
                min: 1,
                max: 10,
                divisions: 9,
                value: intensity,
                activeColor: const Color(0xFFF97316),
                onChanged: (v) => setLocal(() => intensity = v),
              ),
              TextFormField(
                initialValue: '$duration',
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(labelText: 'Durata (minuti)'),
                onChanged: (v) => duration = int.tryParse(v) ?? 60,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annulla'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Salva'),
            ),
          ],
        ),
      ),
    );

    if (saved == true) {
      setState(() {
        _logs.add(
          WorkoutLog(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            dateTime: DateTime.now(),
            intensity: intensity.round(),
            durationMinutes: duration,
            focusMuscle: muscle,
          ),
        );
      });
      await _persist();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    final currentForm = currentTransformationForMonths(_months);
    final nextForm = nextTransformationForMonths(_months);
    final targetDate = _targetDateForNextStage(nextForm);

    final pages = [
      TransformationsScreen(
        months: _months,
        onAddMonth: () {
          setState(() => _months += 1);
          _persist();
        },
        onResetMonths: () {
          setState(() => _months = 0);
          _persist();
        },
      ),
      CalendarScreen(
        logs: _logs,
        nextStage: nextForm,
        nextStageTargetDate: targetDate,
        onAddQuickLog: _openQuickLogDialog,
      ),
      WorkoutScreen(
        exercises: _exercises,
        onAddExercise: (name, muscle, sets, reps, kg) {
          setState(() {
            _exercises.add(
              ExerciseItem(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: name,
                muscle: muscle,
                sets: sets,
                reps: reps,
                kg: kg,
              ),
            );
          });
          _persist();
        },
        onUpdateExercise: (index, sets, reps, kg) {
          setState(() {
            final item = _exercises[index];
            item.sets = sets.clamp(1, 30);
            item.reps = reps.clamp(1, 100);
            item.kg = kg.clamp(0, 999);
          });
          _persist();
        },
      ),
      MotivationScreen(trainedToday: _trainedToday),
      CoachScreen(
        currentForm: currentForm,
        months: _months,
        exercises: _exercises,
        logs: _logs,
      ),
      FocusScreen(
        focusEnabled: _focusEnabled,
        dnsStatus: _dnsStatus,
        onToggleFocus: (val) {
          setState(() => _focusEnabled = val);
          _persist();
        },
        onChangeDnsStatus: (st) {
          setState(() => _dnsStatus = st);
          _persist();
        },
      ),
      SocialScreen(
        myFormName: currentForm.name,
        friends: _friends,
        onAddFriend: (name) {
          setState(() {
            _friends.add(
              FriendChallenge(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                name: name,
                form: 'Base',
                challengeText: 'Nuova sfida 30gg: 0/30 giorni',
                progressPercent: 0,
              ),
            );
          });
          _persist();
        },
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D0F14),
        title: const Text(
          'SAIYANLOCK',
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 0.6),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Chip(
                label: Text(
                  currentForm.name,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                ),
                backgroundColor: const Color(0xFF1B2130),
              ),
            ),
          ),
        ],
      ),
      body: pages[_navIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        backgroundColor: const Color(0xFF0D0F14),
        onDestinationSelected: (i) => setState(() => _navIndex = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.auto_awesome), label: 'Forme'),
          NavigationDestination(icon: Icon(Icons.calendar_month), label: 'Calendario'),
          NavigationDestination(icon: Icon(Icons.fitness_center), label: 'Scheda'),
          NavigationDestination(icon: Icon(Icons.local_fire_department), label: 'Carica'),
          NavigationDestination(icon: Icon(Icons.psychology), label: 'Coach'),
          NavigationDestination(icon: Icon(Icons.shield), label: 'Focus'),
          NavigationDestination(icon: Icon(Icons.group), label: 'Sfide'),
        ],
      ),
    );
  }
}
