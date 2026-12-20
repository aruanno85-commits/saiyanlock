class ExerciseItem {
  final String id;
  final String name;
  final String muscle;
  int sets;
  int reps;
  double kg;
ExerciseItem({
    required this.id,
    required this.name,
    required this.muscle,
    required this.sets,
    required this.reps,
    required this.kg,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'muscle': muscle,
        'sets': sets,
        'reps': reps,
        'kg': kg,
      };

  factory ExerciseItem.fromJson(Map<String, dynamic> json) => ExerciseItem(
        id: json['id'] as String,
        name: json['name'] as String,
        muscle: json['muscle'] as String,
        sets: (json['sets'] as num).toInt(),
        reps: (json['reps'] as num).toInt(),
        kg: (json['kg'] as num).toDouble(),
      );
}
