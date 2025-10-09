import 'package:client/feature/home/model/song_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:just_audio/just_audio.dart';

part 'current_song_notifier.g.dart';

@riverpod
class CurrentSongNotifier extends _$CurrentSongNotifier {
  AudioPlayer? audioPlayer;
  bool isPlaying = false;

  @override
  SongModel? build() {
    return null;
  }

  /// Load and start playing a new song
  Future<void> updateSong(SongModel song) async {
    // Dispose any old audio player
    await audioPlayer?.dispose();

    audioPlayer = AudioPlayer();
    final audioSource = AudioSource.uri(Uri.parse(song.song_url));
    audioPlayer!.setAudioSource(audioSource);

    // Listen for playback completion
    audioPlayer!.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        audioPlayer!.seek(Duration.zero);
        audioPlayer!.pause();
        isPlaying = isPlaying;

        if (state != null) {
          state = state!.copyWith(isPlaying: isPlaying);
        }
      }
    });

    await audioPlayer!.play();
    isPlaying = !isPlaying;
    state = song.copyWith(isPlaying: isPlaying);
  }

  /// Play or pause toggle
  void playPause() {
    if (isPlaying) {
      audioPlayer!.pause();
    } else {
      audioPlayer!.play();
    }

    isPlaying = !isPlaying;

    state = state!.copyWith(isPlaying: isPlaying);
  }

  /// Seek to a specific position
  void seek(double val) {
    final duration = audioPlayer?.duration;
    if (duration == null) return;

    audioPlayer!.seek(
      Duration(milliseconds: (val * duration.inMilliseconds).toInt()),
    );
  }
}
