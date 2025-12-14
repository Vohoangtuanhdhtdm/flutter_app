import 'package:flutter/material.dart';
import 'package:flutter_app/views/music-page/state/audio_state.dart';
import 'package:flutter_app/views/music-page/widgets/control_buttons.dart';
import 'package:flutter_app/views/music-page/widgets/current_music_info.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';

class HomeMusicScreen extends StatelessWidget {
  const HomeMusicScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final audioState = context.watch<AudioState>();
    return Scaffold(
      appBar: AppBar(title: const Text('Home Music Screen')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: StreamBuilder<SequenceState?>(
                stream: audioState.player.sequenceStateStream,
                builder: (context, snapshot) {
                  final state = snapshot.data;
                  if (state?.sequence.isEmpty ?? true) {
                    return const SizedBox.shrink();
                  }
                  return CurrentMusicInfo(
                    state!.currentSource!.tag as MediaItem,
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            ControlButtons(audioState.player),
            const SizedBox(height: 8),
            SizedBox(
              height: 300,
              child: StreamBuilder(
                stream: audioState.player.sequenceStateStream,
                builder: (context, snapshot) {
                  if (snapshot.hasData) {
                    final state = snapshot.data;
                    final sequence = state?.sequence ?? [];
                    return ListView.builder(
                      itemCount: sequence.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          selected: index == state?.currentIndex,
                          title: Text(sequence[index].tag.title as String),
                          onTap: () async {
                            audioState.player.seek(Duration.zero, index: index);
                          },
                        );
                      },
                    );
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
