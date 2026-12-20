import 'dart:async';
import 'package:flutter/material.dart';
import '../models/transformation.dart';

class CountdownTransformationWidget extends StatefulWidget {
  final TransformationStage nextStage;
  final DateTime targetDate;

  const CountdownTransformationWidget({
    super.key,
    required this.nextStage,
    required this.targetDate,
  });

  @override
  State<CountdownTransformationWidget> createState() =>
      _CountdownTransformationWidgetState();
}

class _CountdownTransformationWidgetState
    extends State<CountdownTransformationWidget> {
  Timer? _timer;
  Duration _remaining = Duration.zero;

  @override
  void initState() {
    super.initState();
    _recompute();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _recompute());
  }

  void _recompute() {
    final now = DateTime.now();
    final diff = widget.targetDate.difference(now);
    if (!mounted) return;
    setState(() {
      _remaining = diff.isNegative ? Duration.zero : diff;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _two(int n) => n.toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    final days = _remaining.inDays;
    final hours = _remaining.inHours.remainder(24);
    final minutes = _remaining.inMinutes.remainder(60);
    final seconds = _remaining.inSeconds.remainder(60);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF131722),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF283146)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'PROSSIMA FORMA: ${widget.nextStage.name.toUpperCase()}',
            style: const TextStyle(
              color: Color(0xFFF97316),
              fontWeight: FontWeight.w800,
              fontSize: 12,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${days}g ${_two(hours)}h ${_two(minutes)}m ${_two(seconds)}s',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 22,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Sblocco previsto al mese ${widget.nextStage.requiredMonths}',
            style: const TextStyle(color: Colors.white70, fontSize: 12),
          ),
        ],
      ),
    );
  }
}
