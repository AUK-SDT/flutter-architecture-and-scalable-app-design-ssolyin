import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/jokes/data/datasources/joke_remote_data_source.dart';
import 'features/jokes/data/repositories/joke_repository_impl.dart';
import 'features/jokes/domain/repositories/joke_repository.dart';
import 'features/jokes/presentation/bloc/joke_bloc.dart';
import 'features/jokes/presentation/bloc/joke_event.dart';
import 'features/jokes/presentation/screens/home_screen.dart';

void main() {
  final remoteDataSource = JokeRemoteDataSource();
  final repository = JokeRepositoryImpl(remoteDataSource: remoteDataSource);

  runApp(MyApp(repository: repository));
}

class MyApp extends StatelessWidget {
  final JokeRepository repository;

  const MyApp({super.key, required this.repository});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => JokeBloc(repository: repository)..add(GetNewJoke()),
      child: MaterialApp(
        title: 'Clean Architecture Jokes',
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
        home: const HomeScreen(),
      ),
    );
  }
}