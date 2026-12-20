import '../models/exercise_log.dart';
import '../models/transformation.dart';
import '../models/workout_log.dart';

class CoachAiService {
  String buildCoachReply({
    required String prompt,
    required TransformationStage currentForm,
    required int months,
    required List<ExerciseItem> exercises,
    required List<WorkoutLog> logs,
  }) {
    final q = prompt.trim().toLowerCase();
    final totalSessions = logs.length;
    final avgIntensity = logs.isEmpty
        ? 0.0
        : logs.map((e) => e.intensity).reduce((a, b) => a + b) / logs.length;

    if (q.contains('stanco') || q.contains('fatica') || q.contains('recupero')) {
      return 'Forma attuale: ${currentForm.name} ($months mesi, $totalSessions sessioni registrate). '
          'Se senti fatica accumulata, riduci il volume del 20–30% per 4–5 giorni, mantieni il movimento leggero e dormi 7.5–9 ore. '
          'La costanza vince sempre sull’esaurimento.';
    }

    if (q.contains('scheda') || q.contains('esercizio') || q.contains('carico') || q.contains('kg')) {
      if (exercises.isEmpty) {
        return 'Non hai ancora esercizi nella scheda. Aggiungi 3–5 movimenti base (spinta, tirata, gambe) e progredisci con piccoli aumenti di carico (+1.25–2.5 kg) quando completi tutte le serie con tecnica pulita.';
      }
      final sample = exercises.take(3).map((e) => '${e.name} (${e.sets}x${e.reps} @ ${e.kg} kg)').join(', ');
      return 'Nella tua scheda hai ${exercises.length} esercizi (es. $sample). '
          'Quando chiudi tutte le serie previste con margine tecnico di 1–2 ripetizioni, alza leggermente il carico nella seduta successiva.';
    }

    if (q.contains('focus') || q.contains('distraz') || q.contains('dns')) {
      return 'Per proteggere il focus: attiva la modalità Focus nell’app e configura il DNS privato di sistema (es. dns.adguard-dns.com) per ridurre le distrazioni web durante studio, lavoro o allenamento.';
    }

    return 'Stato attuale: ${currentForm.name} ($months mesi). '
        'Hai registrato $totalSessions allenamenti (intensità media ${avgIntensity.toStringAsFixed(1)}/10) e ${exercises.length} esercizi in scheda. '
        'Obiettivo di oggi: riscaldamento curato, serie portate con precisione e zero distrazioni.';
  }
}
