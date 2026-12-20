class TransformationStage {
  final int id;
  final String name;
  final int requiredMonths;
  final String assetPath;
  final String subtitle;
  final String quote;

  const TransformationStage({
    required this.id,
    required this.name,
    required this.requiredMonths,
    required this.assetPath,
    required this.subtitle,
    required this.quote,
  });
}

const List<TransformationStage> kTransformationStages = [
  TransformationStage(
    id: 0,
    name: 'Base',
    requiredMonths: 0,
    assetPath: 'assets/gifs/tenor_gif1439100683517381717.gif',
    subtitle: 'Fondamenta e disciplina quotidiana',
    quote: 'Ogni grande scalata inizia dal primo passo.',
  ),
  TransformationStage(
    id: 1,
    name: 'Kaioken',
    requiredMonths: 4,
    assetPath: 'assets/gifs/tenor_gif1439100683517381717.gif',
    subtitle: 'Spinta esplosiva e intensità mirata',
    quote: 'Spingi oltre il limite con controllo e testa.',
  ),
  TransformationStage(
    id: 2,
    name: 'Super Saiyan',
    requiredMonths: 12,
    assetPath: 'assets/gifs/tenor_gif3936072674180199622.gif',
    subtitle: 'Primo anno di costanza reale',
    quote: 'La costanza trasforma lo sforzo in identità.',
  ),
  TransformationStage(
    id: 3,
    name: 'Super Saiyan 2',
    requiredMonths: 14,
    assetPath: 'assets/gifs/tenor_gif867647444531202722.gif',
    subtitle: 'Scatto di qualità e precisione',
    quote: 'Più tecnica, meno distrazioni, più potenza.',
  ),
  TransformationStage(
    id: 4,
    name: 'Super Saiyan 3',
    requiredMonths: 17,
    assetPath: 'assets/gifs/tenor_gif1551423271791897330.gif',
    subtitle: 'Energia pura e resistenza mentale',
    quote: 'Resta saldo anche quando la fatica sale.',
  ),
  TransformationStage(
    id: 5,
    name: 'Super Saiyan 4',
    requiredMonths: 20,
    assetPath: 'assets/gifs/tenor_gif5285353472867393277.gif',
    subtitle: 'Istinto grezzo e forza concreta',
    quote: 'I fatti contano più delle parole.',
  ),
  TransformationStage(
    id: 6,
    name: 'Super Saiyan 5',
    requiredMonths: 25,
    assetPath: 'assets/gifs/tenor_gif5420144690877365464.gif',
    subtitle: 'Soglia avanzata di dedizione',
    quote: 'Costruito giorno dopo giorno, senza scuse.',
  ),
  TransformationStage(
    id: 7,
    name: 'Super Saiyan God',
    requiredMonths: 28,
    assetPath: 'assets/gifs/tenor_gif7094487432151579343.gif',
    subtitle: 'Equilibrio, lucidità e controllo',
    quote: 'La vera forza è calma e precisa.',
  ),
  TransformationStage(
    id: 8,
    name: 'Super Saiyan Blue',
    requiredMonths: 30,
    assetPath: 'assets/gifs/tenor_gif4253561116280141757.gif',
    subtitle: 'Calma assoluta sotto pressione',
    quote: 'Controllo totale in ogni sessione.',
  ),
  TransformationStage(
    id: 9,
    name: 'Super Saiyan Blue Kaioken',
    requiredMonths: 31,
    assetPath: 'assets/gifs/tenor_gif1577025161578896242.gif',
    subtitle: 'Picco di intensità e focus',
    quote: 'Massima spinta quando serve davvero.',
  ),
  TransformationStage(
    id: 10,
    name: 'Ultra Istinto (Base)',
    requiredMonths: 32,
    assetPath: 'assets/gifs/tenor_gif5690480447189404546.gif',
    subtitle: 'Reattività automatica e abitudine',
    quote: 'L’allenamento diventa parte di te.',
  ),
  TransformationStage(
    id: 11,
    name: 'Ultra Istinto Mastered',
    requiredMonths: 34,
    assetPath: 'assets/gifs/tenor_gif4835009298655185204.gif',
    subtitle: 'Padronanza e continuità superiore',
    quote: 'Nessuna esitazione, solo esecuzione.',
  ),
  TransformationStage(
    id: 12,
    name: 'True Ultra Instinct',
    requiredMonths: 36,
    assetPath: 'assets/gifs/tenor_gif3783599447335541043.gif',
    subtitle: 'Vetta del percorso: 36 mesi',
    quote: 'Hai forgiato una disciplina incrollabile.',
  ),
];

TransformationStage currentTransformationForMonths(int months) {
  TransformationStage current = kTransformationStages.first;
  for (final stage in kTransformationStages) {
    if (months >= stage.requiredMonths) {
      current = stage;
    } else {
      break;
    }
  }
  return current;
}

TransformationStage nextTransformationForMonths(int months) {
  for (final stage in kTransformationStages) {
    if (months < stage.requiredMonths) {
      return stage;
    }
  }
  return kTransformationStages.last;
}
