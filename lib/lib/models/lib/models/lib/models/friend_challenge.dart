class FriendChallenge {
  final String id;
  final String name;
  final String form;
  final String challengeText;
  final int progressPercent;

  const FriendChallenge({
    required this.id,
    required this.name,
    required this.form,
    required this.challengeText,
    required this.progressPercent,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'form': form,
        'challengeText': challengeText,
        'progressPercent': progressPercent,
      };

  factory FriendChallenge.fromJson(Map<String, dynamic> json) => FriendChallenge(
        id: json['id'] as String,
        name: json['name'] as String,
        form: json['form'] as String,
        challengeText: json['challengeText'] as String,
        progressPercent: (json['progressPercent'] as num).toInt(),
      );
}
