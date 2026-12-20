import 'package:flutter/material.dart';
import '../models/transformation.dart';

class TransformationsScreen extends StatelessWidget {
  final int months;
  final VoidCallback onAddMonth;
  final VoidCallback onResetMonths;

  const TransformationsScreen({
    super.key,
    required this.months,
    required this.onAddMonth,
    required this.onResetMonths,
  });

  @override
  Widget build(BuildContext context) {
    final current = currentTransformationForMonths(months);
    final next = nextTransformationForMonths(months);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          color: const Color(0xFF131722),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  current.name.toUpperCase(),
                  style: const TextStyle(
                    color: Color(0xFFF97316),
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  current.subtitle,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: Image.asset(
                      current.assetPath,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: const Color(0xFF1D2433),
                        alignment: Alignment.center,
                        child: const Text(
                          'GIF in caricamento / asset mancante',
                          style: TextStyle(color: Colors.white60),
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '“${current.quote}”',
                  style: const TextStyle(
                    fontStyle: FontStyle.italic,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Mesi completati: $months  •  Prossima forma: ${next.name} (${next.requiredMonths} mesi)',
                  style: const TextStyle(color: Color(0xFF38BDF8), fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    ElevatedButton.icon(
                      onPressed: onAddMonth,
                      icon: const Icon(Icons.add),
                      label: const Text('+1 Mese'),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton(
                      onPressed: onResetMonths,
                      child: const Text('Reset'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'TUTTE LE FORME (0–36 MESI)',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Colors.white70,
            letterSpacing: 0.5,
          ),
        ),
        const SizedBox(height: 8),
        ...kTransformationStages.map((stage) {
          final unlocked = months >= stage.requiredMonths;
          return Card(
            color: unlocked ? const Color(0xFF171E2E) : const Color(0xFF10131C),
            child: ListTile(
              leading: Icon(
                unlocked ? Icons.check_circle : Icons.lock_outline,
                color: unlocked ? const Color(0xFFF97316) : Colors.white38,
              ),
              title: Text(
                stage.name,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: unlocked ? Colors.white : Colors.white54,
                ),
              ),
              subtitle: Text('${stage.requiredMonths} mesi • ${stage.subtitle}'),
            ),
          );
        }),
      ],
    );
  }
}
