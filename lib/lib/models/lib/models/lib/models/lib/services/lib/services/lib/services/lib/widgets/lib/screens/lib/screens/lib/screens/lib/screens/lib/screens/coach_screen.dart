import 'package:flutter/material.dart';
import '../models/exercise_log.dart';
import '../models/transformation.dart';
import '../models/workout_log.dart';
import '../services/coach_ai_service.dart';

class CoachScreen extends StatefulWidget {
  final TransformationStage currentForm;
  final int months;
  final List<ExerciseItem> exercises;
  final List<WorkoutLog> logs;

  const CoachScreen({
    super.key,
    required this.currentForm,
    required this.months,
    required this.exercises,
    required this.logs,
  });

  @override
  State<CoachScreen> createState() => _CoachScreenState();
}

class _CoachScreenState extends State<CoachScreen> {
  final CoachAiService _coach = CoachAiService();
  final TextEditingController _controller = TextEditingController();
  final List<({bool isUser, String text})> _messages = [
    (
      isUser: false,
      text: 'Pronto. Chiedimi come gestire la scheda, il recupero o il focus di oggi.',
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _send([String? preset]) {
    final text = (preset ?? _controller.text).trim();
    if (text.isEmpty) return;

    final reply = _coach.buildCoachReply(
      prompt: text,
      currentForm: widget.currentForm,
      months: widget.months,
      exercises: widget.exercises,
      logs: widget.logs,
    );

    setState(() {
      _messages.add((isUser: true, text: text));
      _messages.add((isUser: false, text: reply));
      if (preset == null) _controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
          child: Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ActionChip(
                label: const Text('Sono stanco / recupero'),
                onPressed: () => _send('Sono stanco e sento fatica, come gestisco il recupero?'),
              ),
              ActionChip(
                label: const Text('Consiglio scheda / carichi'),
                onPressed: () => _send('Come posso migliorare scheda e carichi?'),
              ),
              ActionChip(
                label: const Text('Focus e DNS'),
                onPressed: () => _send('Come proteggere il focus e usare il DNS?'),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: _messages.length,
            itemBuilder: (context, index) {
              final m = _messages[index];
              return Align(
                alignment: m.isUser ? Alignment.centerRight : Alignment.centerLeft,
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  constraints: const BoxConstraints(maxWidth: 340),
                  decoration: BoxDecoration(
                    color: m.isUser ? const Color(0xFFF97316) : const Color(0xFF131722),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    m.text,
                    style: TextStyle(
                      color: m.isUser ? Colors.black : Colors.white,
                      fontWeight: m.isUser ? FontWeight.w700 : FontWeight.w400,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Scrivi al Coach...',
                      filled: true,
                      fillColor: Color(0xFF131722),
                      border: OutlineInputBorder(borderSide: BorderSide.none),
                    ),
                    onSubmitted: (_) => _send(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: () => _send(),
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
