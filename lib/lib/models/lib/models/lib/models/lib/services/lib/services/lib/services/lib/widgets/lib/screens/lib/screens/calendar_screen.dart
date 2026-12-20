import 'package:flutter/material.dart';
import '../models/transformation.dart';
import '../models/workout_log.dart';
import '../widgets/countdown_transformation_widget.dart';

class CalendarScreen extends StatelessWidget {
  final List<WorkoutLog> logs;
  final TransformationStage nextStage;
  final DateTime nextStageTargetDate;
  final VoidCallback onAddQuickLog;

  const CalendarScreen({
    super.key,
    required this.logs,
    required this.nextStage,
    required this.nextStageTargetDate,
    required this.onAddQuickLog,
  });

  String _formatDate(DateTime dt) {
    final d = dt.day.toString().padLeft(2, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final h = dt.hour.toString().padLeft(2, '0');
    final min = dt.minute.toString().padLeft(2, '0');
    return '$d/$m/${dt.year} • $h:$min';
  }

  @override
  Widget build(BuildContext context) {
    final sorted = [...logs]..sort((a, b) => b.dateTime.compareTo(a.dateTime));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        CountdownTransformationWidget(
          nextStage: nextStage,
          targetDate: nextStageTargetDate,
        ),
        const SizedBox(height: 14),
        ElevatedButton.icon(
          onPressed: onAddQuickLog,
          icon: const Icon(Icons.add),
          label: const Text('Registra allenamento di oggi'),
        ),
        const SizedBox(height: 16),
        Text(
          'STORICO ALLENAMENTI (${sorted.length})',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            color: Colors.white70,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        if (sorted.isEmpty)
          const Card(
            color: Color(0xFF131722),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Nessun allenamento registrato ancora. Tocca il pulsante qui sopra per iniziare.',
                style: TextStyle(color: Colors.white70),
              ),
            ),
          )
        else
          ...sorted.map(
            (log) => Card(
              color: const Color(0xFF131722),
              child: ListTile(
                leading: const Icon(Icons.bolt, color: Color(0xFFF97316)),
                title: Text(
                  '${log.focusMuscle} • ${log.durationMinutes} min',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(_formatDate(log.dateTime)),
                trailing: Chip(
                  label: Text('Int. ${log.intensity}/10'),
                  backgroundColor: const Color(0xFF1D2433),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
