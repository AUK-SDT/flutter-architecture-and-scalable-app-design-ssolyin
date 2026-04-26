import '../../domain/entities/joke.dart';
import '../../domain/repositories/joke_repository.dart';
import '../datasources/joke_remote_data_source.dart';

/// Implements the domain contract. Connects the remote API to the app
/// and handles the new business logic for storing favorites in-memory.
class JokeRepositoryImpl implements JokeRepository {
  final JokeRemoteDataSource remoteDataSource;
  final List<Joke> _favorites = []; // In-memory storage for the new feature

  JokeRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Joke> getRandomJoke() async {
    return await remoteDataSource.fetchRandomJoke();
  }

  @override
  List<Joke> getFavoriteJokes() {
    return List.unmodifiable(_favorites);
  }

  @override
  void saveJokeToFavorites(Joke joke) {
    // Prevent duplicates
    if (!_favorites.any((fav) => fav.id == joke.id)) {
      _favorites.add(joke);
    }
  }
}