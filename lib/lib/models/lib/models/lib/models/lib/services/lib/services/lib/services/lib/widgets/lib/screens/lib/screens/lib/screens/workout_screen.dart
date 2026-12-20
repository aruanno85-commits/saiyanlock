import 'package:flutter/material.dart';
import '../models/exercise_log.dart';

class WorkoutScreen extends StatelessWidget {
  final List<ExerciseItem> exercises;
  final void Function(String name, String muscle, int sets, int reps, double kg)
      onAddExercise;
  final void Function(int index, int sets, int reps, double kg)
      onUpdateExercise;

  const WorkoutScreen({
    super.key,
    required this.exercises,
    required this.onAddExercise,
    required this.onUpdateExercise,
  });

  Future<void> _showAddDialog(BuildContext context) async {
    String name = '';
    String muscle = 'Petto';
    int sets = 4;
    int reps = 10;
    double kg = 40;

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          backgroundColor: const Color(0xFF131722),
          title: const Text('Nuovo esercizio'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: 'Nome esercizio'),
                  onChanged: (v) => name = v.trim(),
                ),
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
                  onChanged: (v) => setLocal(() => muscle = v ?? 'Petto'),
                ),
                TextFormField(
                  initialValue: '$sets',
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Serie'),
                  onChanged: (v) => sets = int.tryParse(v) ?? 4,
                ),
                TextFormField(
                  initialValue: '$reps',
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: 'Ripetizioni'),
                  onChanged: (v) => reps = int.tryParse(v) ?? 10,
                ),
                TextFormField(
                  initialValue: '$kg',
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Carico (kg)'),
                  onChanged: (v) =>
                      kg = double.tryParse(v.replaceAll(',', '.')) ?? 40,
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Annulla'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Aggiungi'),
            ),
          ],
        ),
      ),
    );

    if (ok == true && name.isNotEmpty) {
      onAddExercise(name, muscle, sets, reps, kg);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddDialog(context),
        child: const Icon(Icons.add),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: exercises.length,
        itemBuilder: (context, index) {
          final item = exercises[index];
          return Card(
            color: const Color(0xFF131722),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.muscle}  •  ${item.sets}x${item.reps} @ ${item.kg} kg',
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: [
                      OutlinedButton(
                        onPressed: () => onUpdateExercise(
                          index,
                          item.sets,
                          item.reps,
                          item.kg + 2.5,
                        ),
                        child: const Text('+2.5 kg'),
                      ),
                      OutlinedButton(
                        onPressed: () => onUpdateExercise(
                          index,
                          item.sets,
                          item.reps + 1,
                          item.kg,
                        ),
                        child: const Text('+1 rep'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
