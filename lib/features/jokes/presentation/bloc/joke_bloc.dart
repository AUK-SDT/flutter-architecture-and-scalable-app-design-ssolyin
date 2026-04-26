import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/joke_repository.dart';
import 'joke_event.dart';
import 'joke_state.dart';

class JokeBloc extends Bloc<JokeEvent, JokeState> {
  final JokeRepository repository;

  JokeBloc({required this.repository}) : super(JokeLoading()) {
    on<GetNewJoke>(_onGetNewJoke);
    on<SaveCurrentJoke>(_onSaveCurrentJoke);
  }

  Future<void> _onGetNewJoke(GetNewJoke event, Emitter<JokeState> emit) async {
    emit(JokeLoading());
    try {
      final joke = await repository.getRandomJoke();
      final favorites = repository.getFavoriteJokes();
      emit(JokeLoaded(joke: joke, favorites: favorites));
    } catch (e) {
      emit(JokeError(e.toString()));
    }
  }

  void _onSaveCurrentJoke(SaveCurrentJoke event, Emitter<JokeState> emit) {
    if (state is JokeLoaded) {
      repository.saveJokeToFavorites(event.joke);
      // Re-emit loaded state with updated favorites
      emit(JokeLoaded(
          joke: (state as JokeLoaded).joke,
          favorites: repository.getFavoriteJokes()
      ));
    }
  }
}