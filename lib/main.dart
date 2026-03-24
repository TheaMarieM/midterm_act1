import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false, 
    home: Scaffold(body: XylophonePage())
  ));
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {

  final player = AudioPlayer();

  void playSound(int soundNumber) async {
    await player.stop();

    await player.play(AssetSource('note$soundNumber.mp3'));
  }

  Widget buildKey(Color color, int soundNumber) {
    return GestureDetector(
      onTap: () => playSound(soundNumber),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(15), 
          border: Border.all(
            color: Colors.black, 
            width: 3.0,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 4,
              offset: const Offset(2, 2),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 60),
        const Text(
          "SOUND BORED",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
            color: Colors.black54,
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: GridView.count(
              crossAxisCount: 3, // 3 buttons per row
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                buildKey(const Color(0xFF90EE90), 1),
                buildKey(Colors.green, 2),
                buildKey(Colors.lightGreenAccent, 3),
                buildKey(const Color(0xFFFFDAB9), 4),
                buildKey(Colors.orange, 5),
                buildKey(Colors.orangeAccent, 6),
                buildKey(Colors.deepOrange, 7),
                buildKey(const Color(0xFFF08080), 8),
                buildKey(const Color(0xFFFFC0CB), 9),
                buildKey(const Color(0xFFB0E0E6), 10),
                buildKey(Colors.cyan, 11),
                buildKey(Colors.blue, 12),
              ],
            ),
          ),
        ),
      ],
    );
  }
}