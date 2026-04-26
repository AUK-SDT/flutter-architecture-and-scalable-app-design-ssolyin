# Flutter Joke Generator

## What the app does

This application fetches random jokes from a public API and displays them to the user. Users can generate new jokes on demand and save their favorite jokes to a dedicated "Favorites" list for later viewing.

## How to run it

1. Ensure you have the Flutter SDK installed.
2. Clone this repository.
3. Run `flutter pub get` in your terminal to install dependencies (`http` and `flutter_bloc`).
4. Run `flutter run` to launch the app on your connected device or emulator.

## Which API it uses

This app uses the [Official Random Joke API](https://official-joke-api.appspot.com/random_joke). It is an open, keyless API that returns JSON data containing a joke setup and punchline.

## Project Structure

The project is built using **Clean/Layered Architecture** and is separated into three main layers within `lib/features/jokes/`:

- **Domain (`/domain`)**: Contains the core business rules. It holds pure Dart classes like the `Joke` entity and the abstract `JokeRepository` contract. It has no dependencies on the framework or network.
- **Data (`/data`)**: Handles data fetching and parsing. It includes the `JokeModel` (DTO), the `JokeRemoteDataSource` (API calls), and the `JokeRepositoryImpl` (which implements the domain contract and stores the local favorites array).
- **Presentation (`/presentation`)**: Handles the UI and State Management. It contains the screens (`HomeScreen` and `FavoritesScreen`) and the `JokeBloc` which communicates with the domain layer.

## Where the main business logic is located

The core business logic (fetching jokes and saving favorites) is governed by the `JokeRepository` contract in the **Domain layer**. The actual execution of this logic (managing the in-memory favorites list and making API calls) occurs in the `JokeRepositoryImpl` inside the **Data layer**. State transformations based on user interaction are handled in the `JokeBloc` inside the **Presentation layer**.
