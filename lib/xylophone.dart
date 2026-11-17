import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // FIX: remove the automatic "assets/" prefix so that
  // AssetSource('lib/Sounds/noteX.wav') matches the path declared in pubspec.yaml
  AudioCache.instance = AudioCache(prefix: '');

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final AudioPlayer player = AudioPlayer();

  Future<void> playSound(int note) async {
    try {
      await player.stop();

      await player.play(
        AssetSource('lib/Sounds/note$note.wav'),
      );

      debugPrint('Playing note$note.wav');
    } catch (e) {
      debugPrint('Audio playback error: $e');
    }
  }

  Widget drawRect({
    double height = 60,
    Color rectColor = Colors.blue,
    double paddingHz = 25,
    int note = 1,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: paddingHz,
        vertical: 10,
      ),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: TextButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          onPressed: () {
            playSound(note);
          },
          child: Container(
            width: double.infinity,
            height: height,
            decoration: BoxDecoration(
              color: rectColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          elevation: 5,
          shadowColor: const Color.fromARGB(255, 209, 42, 42),
          centerTitle: true,
          backgroundColor: const Color.fromARGB(255, 216, 235, 114),
          title: const Text(
            'Xylophone',
            style: TextStyle(
              color: Colors.white,
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              drawRect(rectColor: Colors.blue, paddingHz: 25, note: 1),
              drawRect(rectColor: Colors.orange, paddingHz: 35, note: 2),
              drawRect(rectColor: Colors.yellow, paddingHz: 45, note: 3),
              drawRect(rectColor: Colors.green, paddingHz: 55, note: 4),
              drawRect(
                rectColor: const Color.fromARGB(255, 102, 23, 3),
                paddingHz: 65,
                note: 5,
              ),
              drawRect(rectColor: Colors.indigo, paddingHz: 75, note: 6),
              drawRect(rectColor: Colors.purple, paddingHz: 85, note: 7),
            ],
          ),
        ),
      ),
    );
  }
}