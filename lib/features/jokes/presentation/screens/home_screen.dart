import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/joke_bloc.dart';
import '../bloc/joke_event.dart';
import '../bloc/joke_state.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Random Jokes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.bookmark),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: BlocBuilder<JokeBloc, JokeState>(
            builder: (context, state) {
              if (state is JokeLoading) return const CircularProgressIndicator();
              if (state is JokeError) return Text('Error: ${state.message}');

              if (state is JokeLoaded) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(state.joke.setup, textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    Text(state.joke.punchline, textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: () {
                        final isDuplicate = state.favorites.any((fav) => fav.id == state.joke.id);

                        context.read<JokeBloc>().add(SaveCurrentJoke(state.joke));

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(isDuplicate ? 'Already in favorites!' : 'Saved to favorites!'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.bookmark_add),
                      label: const Text('Save to Favorites'),
                    )
                  ],
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<JokeBloc>().add(GetNewJoke()),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}