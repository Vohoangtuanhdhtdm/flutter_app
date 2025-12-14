import 'package:flutter/material.dart';
import 'package:flutter_app/views/music-page/home_music_screen.dart';
import 'package:flutter_app/views/music-page/state/audio_state.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';

Future<void> main() async {
  await JustAudioBackground.init(
    androidNotificationChannelId: 'com.app.bg_demo.channel.audio',
    androidNotificationChannelName: 'Audio playback',
    androidNotificationOngoing: true,
  );

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      lazy: false,
      create: (_) => AudioState(),
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,

        home: HomeMusicScreen(),
      ),
    );
  }
}
