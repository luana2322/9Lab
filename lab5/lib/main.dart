import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const XylophoneApp());
}

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  // Hàm phát âm thanh theo file
  void playSound(String soundFile) {
    final player = AudioPlayer();
    player.play(AssetSource(soundFile));
  }

  // Widget tạo phím Xylophone
  Expanded buildKey({required Color color, required String soundFile}) {
    return Expanded(
      child: TextButton(
        style: TextButton.styleFrom(
          backgroundColor: color,
        ),
        onPressed: () {
          playSound(soundFile);
        },
        child: const SizedBox.shrink(), // Không hiển thị text
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          title: const Text('Xylophone'),
          backgroundColor: Colors.blueGrey[900],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            buildKey(color: Colors.red, soundFile: 'sounds/sound1.mp3'),
            buildKey(color: Colors.orange, soundFile: 'sounds/sound2.mp3'),
            buildKey(color: Colors.yellow, soundFile: 'sounds/sound3.mp3'),
            buildKey(color: Colors.green, soundFile: 'sounds/sound4.mp3'),
            buildKey(color: Colors.blue, soundFile: 'sounds/sound5.mp3'),
          ],
        ),
      ),
    );
  }
}
