import 'package:material_ui/material_ui.dart';

Color appColor = Colors.green[300] as Color;

class Joke {
  const Joke({
    required this.id,
    required this.title,
    required this.description,
  });

  final String id;
  final String title;
  final String description;
}

const List<Joke> sillyJokes = [
  Joke(id: '1', title: 'Nacho Cheese', description: 'What do you call cheese that isn\'t yours? Nacho cheese!'),
  Joke(id: '2', title: 'Silly Banana', description: 'Why did the banana go to the doctor? Because it wasn\'t peeling well.'),
  Joke(id: '3', title: 'Sleeping Bull', description: 'What do you call a sleeping bull? A bulldozer.'),
  Joke(id: '4', title: 'Ground Beef', description: 'What do you call a cow with no legs? Ground beef.'),
  Joke(id: '5', title: 'Smart Duck', description: 'What do you call a duck that gets all A\'s? A wise quacker.'),
  Joke(id: '6', title: 'Sneezing Laptop', description: 'Why did the computer keep sneezing? It had a bad case of the bytes.'),
  Joke(id: '7', title: 'Broken Pencil', description: 'Why shouldn\'t you write with a broken pencil? Because it\'s pointless.'),
  Joke(id: '8', title: 'Laughing Eggs', description: 'Why don\'t eggs tell jokes? They\'d crack each other up.'),
  Joke(id: '9', title: 'Party Mushroom', description: 'Why did the mushroom get invited to every party? Because he\'s a fungi.'),
  Joke(id: '10', title: 'Sneaky Stairs', description: 'Why don\'t I trust stairs? They\'re always up to something.'),
  Joke(id: '11', title: 'Vampire Snack', description: 'What is a vampire\'s favorite fruit? A neck-tarine.'),
  Joke(id: '12', title: 'Tiny Pebble', description: 'What does a pebble want to be when it grows up? A little boulder.'),
  Joke(id: '13', title: 'Ghost Road', description: 'What kind of street do ghosts like best? Dead ends.'),
  Joke(id: '14', title: 'Karate Pig', description: 'What do you call a pig that does karate? A pork chop.'),
  Joke(id: '15', title: 'Indecisive Bee', description: 'What do you call a bee that can\'t make up its mind? A maybe.'),
  Joke(id: '16', title: 'Sleepy Dino', description: 'What do you call a dinosaur that is sleeping? A dino-snore.'),
  Joke(id: '17', title: 'Fast Snail', description: 'Why did the snail paint a giant S on his car? So people would say, "Look at that S-car go!"'),
  Joke(id: '18', title: 'Tired Orange', description: 'Why did the orange stop rolling down the hill? It ran out of juice.'),
  Joke(id: '19', title: 'Magic Towel', description: 'What gets wetter the more it dries? A towel.'),
  Joke(id: '20', title: 'Long Nose', description: 'Why can\'t your nose be 12 inches long? Because then it would be a foot.'),
  Joke(id: '21', title: 'Extra Pants', description: 'Why do golfers always bring two pairs of pants? In case they get a hole in one.'),
  Joke(id: '22', title: 'Invisible Guy', description: 'Why did the invisible man turn down the job? He couldn\'t see himself doing it.'),
];

void main() => runApp(JokesApp());

class JokesApp extends StatefulWidget {
  const JokesApp({
    super.key,
  });

  @override
  State<JokesApp> createState() => _JokesAppState();
}

class _JokesAppState extends State<JokesApp> {
  String? _favoriteJokeId;

  void _onSelectFavorite(String jokeId) {
    setState(() {
      _favoriteJokeId = _favoriteJokeId == jokeId ? null : jokeId;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: appColor,
          title: const Text("Favorite Jokes"),
        ),
        body: ListView.builder(
          itemCount: sillyJokes.length,
          itemBuilder: (context, index) {
            final joke = sillyJokes[index];
            return FavoriteCard(
              joke: joke,
              isFavorite: joke.id == _favoriteJokeId,
              onFavoriteClick: () => _onSelectFavorite(joke.id),
            );
          },
        ),
      ),
    );
  }
}

class FavoriteCard extends StatefulWidget {
  const FavoriteCard({
    super.key,
    required this.joke,
    required this.isFavorite,
    required this.onFavoriteClick
  });

  final Joke joke;
  final bool isFavorite;
  final VoidCallback onFavoriteClick;

  @override
  State<FavoriteCard> createState() => _FavoriteCardState();
}

class _FavoriteCardState extends State<FavoriteCard> {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(width: .5, color: Colors.grey),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(10, 20, 10, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
           Expanded(
            flex: 7,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.joke.title,
                  style: TextStyle(
                      color: appColor, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 10.0),
                Text(widget.joke.description)
              ],
            ),
          ),
          IconButton(
              onPressed: widget.onFavoriteClick,
              icon: Icon(
                widget.isFavorite ? Icons.favorite : Icons.favorite_border,
                color: widget.isFavorite ? Colors.red : Colors.grey,
              ))
        ],
      ),
    );
  }
}
