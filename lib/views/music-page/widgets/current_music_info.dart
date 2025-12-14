import 'package:flutter/material.dart';
import 'package:just_audio_background/just_audio_background.dart';

class CurrentMusicInfo extends StatelessWidget {
  const CurrentMusicInfo(this.mediaItem, {super.key});

  final MediaItem mediaItem;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Center(child: Image.network(mediaItem.artUri.toString())),
          ),
        ),
        Text(
          mediaItem.album ?? '',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        Text(mediaItem.title),
      ],
    );
  }
}
