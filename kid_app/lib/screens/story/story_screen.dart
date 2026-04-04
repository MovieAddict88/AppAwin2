import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class StoryScreen extends StatefulWidget {
  const StoryScreen({super.key});

  @override
  State<StoryScreen> createState() => _StoryScreenState();
}

class _StoryScreenState extends State<StoryScreen> {
  final FlutterTts _flutterTts = FlutterTts();
  bool _isPlaying = false;
  double _speechRate = 1.0;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    await _flutterTts.setLanguage('en-US');
    await _flutterTts.setSpeechRate(_speechRate);
    await _flutterTts.setVolume(1.0);
  }

  Future<void> _speak(String text) async {
    if (_isPlaying) {
      await _flutterTts.stop();
      setState(() => _isPlaying = false);
    } else {
      await _flutterTts.speak(text);
      setState(() => _isPlaying = true);
    }
  }

  @override
  void dispose() {
    _flutterTts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Stories'),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.purple.shade100,
            child: Row(
              children: [
                const Text('Speed: '),
                Slider(
                  value: _speechRate,
                  min: 0.5,
                  max: 2.0,
                  divisions: 3,
                  label: '${_speechRate}x',
                  onChanged: (value) async {
                    setState(() => _speechRate = value);
                    await _flutterTts.setSpeechRate(value);
                  },
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _StoryCard(
                  title: 'The Lost Kitten',
                  difficulty: 'Easy',
                  icon: Icons.pets,
                  color: Colors.pink,
                  content: '''Tommy the kitten was playing in the garden. He saw a butterfly and followed it. When he looked around, he didn't know where he was!

"Meow, meow!" cried Tommy.

A kind dog named Max heard Tommy crying. "Don't worry, I'll help you find your way home," said Max.

Together they walked past the big oak tree, crossed the small bridge, and finally saw Tommy's house.

"Thank you, Max!" said Tommy. And they became best friends forever.''',
                ),
                const SizedBox(height: 16),
                _StoryCard(
                  title: 'The Brave Little Mouse',
                  difficulty: 'Medium',
                  icon: Icons.mouse,
                  color: Colors.orange,
                  content: '''Once upon a time, there was a little mouse named Milo. Milo was very small, but he had a very big heart.

One day, Milo heard a loud noise. It was the farmer's cat! All the other mice ran away, but Milo stood still.

"Please don't hurt my friends," Milo said bravely.

The cat was surprised. "You are very brave for such a little mouse," said the cat.

And from that day on, the cat and the mice became friends.''',
                ),
                const SizedBox(height: 16),
                _StoryCard(
                  title: 'The Magic Tree',
                  difficulty: 'Easy',
                  icon: Icons.park,
                  color: Colors.green,
                  content: '''In the middle of the forest, there stood a very old tree. It was not like other trees.

This tree could talk!

"Hello," said the tree to a little girl named Lily.

Lily was amazed. "You can talk!"

"Yes," said the tree. "I have been here for five hundred years. I have seen many things."

Lily visited the tree every day. The tree told her stories about the forest and all its animals.

They became the best of friends.''',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StoryCard extends StatelessWidget {
  final String title;
  final String difficulty;
  final IconData icon;
  final Color color;
  final String content;

  const _StoryCard({
    required this.title,
    required this.difficulty,
    required this.icon,
    required this.color,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: color,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: Colors.white, size: 32),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: color.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          difficulty,
                          style: TextStyle(
                            color: color,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              content,
              style: const TextStyle(fontSize: 14, height: 1.5),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border),
                  label: const Text('Favorite'),
                ),
                ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.volume_up),
                  label: const Text('Read Aloud'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
