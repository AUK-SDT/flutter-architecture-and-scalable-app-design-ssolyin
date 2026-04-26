import 'package:equatable/equatable.dart';

import '../../domain/entities/joke.dart';

abstract class JokeEvent extends Equatable {
  const JokeEvent();

  @override
  List<Object?> get props => [];
}

class GetNewJoke extends JokeEvent {}

class SaveCurrentJoke extends JokeEvent {
  final Joke joke;

  const SaveCurrentJoke(this.joke);

  @override
  List<Object?> get props => [joke];
}