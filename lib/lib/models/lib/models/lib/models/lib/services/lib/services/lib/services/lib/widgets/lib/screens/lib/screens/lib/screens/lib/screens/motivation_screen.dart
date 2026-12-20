import 'dart:async';
import 'package:flutter/material.dart';

class MotivationScreen extends StatefulWidget {
  final bool trainedToday;

  const MotivationScreen({
    super.key,
    required this.trainedToday,
  });

  @override
  State<MotivationScreen> createState() => _MotivationScreenState();
}

class _MotivationScreenState extends State<MotivationScreen> {
  static const List<String> _phrases = [
    'L’energia si costruisce agendo, non aspettando la voglia.',
    'Oggi un passo solido vale più di mille promesse.',
    'Controlla la mente, rispetta la tecnica, chiudi il lavoro.',
    'La disciplina resta quando l’entusiasmo cala.',
  ];

  int _phraseIndex = 0;
  int _secondsLeft = 25 * 60;
  bool _running = false;
  Timer? _timer;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggleTimer() {
    if (_running) {
      _timer?.cancel();
      setState(() => _running = false);
      return;
    }

    setState(() => _running = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_secondsLeft <= 1) {
        _timer?.cancel();
        if (!mounted) return;
        setState(() {
          _secondsLeft = 0;
          _running = false;
        });
      } else {
        if (!mounted) return;
        setState(() => _secondsLeft -= 1);
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _running = false;
      _secondsLeft = 25 * 60;
    });
  }

  String _formatClock(int totalSec) {
    final m = (totalSec ~/ 60).toString().padLeft(2, '0');
    final s = (totalSec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF131722),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.trainedToday
                      ? 'STATO OGGI: ALLENAMENTO REGISTRATO'
                      : 'STATO OGGI: IN ATTESA DI SESSIONE',
                  style: TextStyle(
                    color: widget.trainedToday
                        ? const Color(0xFF22C55E)
                        : const Color(0xFFF97316),
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  '“${_phrases[_phraseIndex]}”',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    setState(() {
                      _phraseIndex = (_phraseIndex + 1) % _phrases.length;
                    });
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text('Nuova frase'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          color: const Color(0xFF131722),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'FOCUS TIMER (25:00)',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: Colors.white70,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _formatClock(_secondsLeft),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: Color(0xFF38BDF8),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: _toggleTimer,
                      icon: Icon(_running ? Icons.pause : Icons.play_arrow),
                      label: Text(_running ? 'Pausa' : 'Avvia'),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton(
                      onPressed: _resetTimer,
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
