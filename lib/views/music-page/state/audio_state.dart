import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

class AudioState extends ChangeNotifier {
  late AudioPlayer player;
  static int _nextMediaId = 0;

  final playList = ConcatenatingAudioSource(
    children: [
      ClippingAudioSource(
        start: const Duration(seconds: 60),
        end: const Duration(seconds: 90),
        child: AudioSource.uri(
          Uri.parse(
            "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-7.mp3",
          ),
        ),
        tag: MediaItem(
          id: '${_nextMediaId++}',
          album: "Album 1",
          title: 'Audio Clip 1',
          artUri: Uri.parse(
            "https://i.pinimg.com/736x/00/09/e0/0009e02b2adbb56d8247fe236c7d8086.jpg",
          ),
        ),
      ),
      AudioSource.uri(
        Uri.parse(
          "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-7.mp3",
        ),
        tag: MediaItem(
          id: '${_nextMediaId++}',
          album: "Science Friday",
          title: "A Salute To Head-Scratching Science",
          artUri: Uri.parse(
            "https://media.wnyc.org/i/1400/1400/l/80/1/ScienceFriday_WNYCStudios_1400.jpg",
          ),
        ),
      ),
      AudioSource.uri(
        Uri.parse(
          "https://s3.amazonaws.com/scifri-segments/scifri201711241.mp3",
        ),
        tag: MediaItem(
          id: '${_nextMediaId++}',
          album: "Science Friday",
          title: "From Cat Rheology To Operatic Incompetence",
          artUri: Uri.parse(
            "https://media.wnyc.org/i/1400/1400/l/80/1/ScienceFriday_WNYCStudios_1400.jpg",
          ),
        ),
      ),
      AudioSource.uri(
        Uri.parse("asset:///audio/sample.mp3"),
        tag: MediaItem(
          id: '${_nextMediaId++}',
          album: "Public Domain",
          title: "Nature Sounds",
          artUri: Uri.parse(
            "https://media.wnyc.org/i/1400/1400/l/80/1/ScienceFriday_WNYCStudios_1400.jpg",
          ),
        ),
      ),
    ],
  );

  AudioState() {
    player = AudioPlayer();
    _init();
  }
  Future<void> _init() async {
    player.playbackEventStream.listen(
      (event) {},
      onError: (Object e, StackTrace stackTrace) {
        debugPrint('A stream error occurred: $e');
      },
    );

    try {
      await player.setAudioSource(playList);
    } catch (e) {
      debugPrint("Error loading playlist: $e");
    }
  }

  @override
  void dispose() {
    super.dispose();
    player.dispose();
  }
}
