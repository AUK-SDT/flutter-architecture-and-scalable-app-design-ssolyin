import 'package:equatable/equatable.dart';

import '../../domain/entities/joke.dart';

abstract class JokeState extends Equatable {
  @override
  List<Object?> get props => [];
}

class JokeLoading extends JokeState {}

class JokeLoaded extends JokeState {
  final Joke joke;
  final List<Joke> favorites;

  JokeLoaded({required this.joke, required this.favorites});

  @override
  List<Object?> get props => [joke, favorites];
}

class JokeError extends JokeState {
  final String message;

  JokeError(this.message);

  @override
  List<Object?> get props => [message];
}