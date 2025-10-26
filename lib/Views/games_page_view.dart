import 'package:flutter/material.dart';

import '../Models/game_model.dart';

final List<Game> games = [
  Game(
    title: "Catan",
    genre: "Strategy",
    imageUrl:
        "https://images.pexels.com/photos/411207/pexels-photo-411207.jpeg",
  ),
  Game(
    title: "Monopoly",
    genre: "Economy",
    imageUrl:
        "https://images.pexels.com/photos/1314434/pexels-photo-1314434.jpeg",
  ),
  Game(
    title: "Chess",
    genre: "Classic",
    imageUrl:
        "https://images.pexels.com/photos/411207/pexels-photo-411207.jpeg",
  ),
];

class GamesPageView extends StatelessWidget {
  const GamesPageView({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(title),
      ),
      body: SizedBox(
        height: 300, // or whatever card height fits your design
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          itemCount: games.length,
          itemBuilder: (context, index) {
            return _buildGameCard(context, games[index]);
          },
        ),
      ),
    );
  }

  Widget _buildGameCard(BuildContext context, Game game) {
    final width = MediaQuery.of(context).size.width * 0.6;
    final height = 220.0;

    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        width: width,
        height: height,
        margin: const EdgeInsets.only(right: 12),
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(game.imageUrl),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          // gradient overlay
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black54, Colors.transparent],
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment:
                  MainAxisAlignment.end, // stack content at bottom
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  game.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  game.genre,
                  style: const TextStyle(color: Colors.white70, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
                // you can add more vertical elements here
              ],
            ),
          ),
        ),
      ),
    );
  }
}
