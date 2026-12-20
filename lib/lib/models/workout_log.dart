class WorkoutLog {
  final String id;
  final DateTime dateTime;
  final int intensity;
  final int durationMinutes;
  final String focusMuscle;

  const WorkoutLog({
    required this.id,
    required this.dateTime,
    required this.intensity,
    required this.durationMinutes,
    required this.focusMuscle,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'dateTime': dateTime.toIso8601String(),
        'intensity': intensity,
        'durationMinutes': durationMinutes,
        'focusMuscle': focusMuscle,
      };

  factory WorkoutLog.fromJson(Map<String, dynamic> json) => WorkoutLog(
        id: json['id'] as String,
        dateTime: DateTime.parse(json['dateTime'] as String),
        intensity: (json['intensity'] as num).toInt(),
        durationMinutes: (json['durationMinutes'] as num).toInt(),
        focusMuscle: json['focusMuscle'] as String,
      );
}
