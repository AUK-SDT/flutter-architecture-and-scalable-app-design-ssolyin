import '../../domain/entities/joke.dart';

/// Data Transfer Object (DTO).
/// Extends the pure Joke entity with JSON parsing capabilities.
class JokeModel extends Joke {
  const JokeModel({required super.id, required super.setup, required super.punchline});

  factory JokeModel.fromJson(Map<String, dynamic> json) {
    return JokeModel(
      id: json['id'] as int,
      setup: json['setup'] as String,
      punchline: json['punchline'] as String,
    );
  }
}