import '../entities/joke.dart';

/// The contract that any data layer must fulfill.
/// The domain layer dictates WHAT needs to be done, not HOW.
abstract class JokeRepository {
  Future<Joke> getRandomJoke();
  List<Joke> getFavoriteJokes();
  void saveJokeToFavorites(Joke joke);
}