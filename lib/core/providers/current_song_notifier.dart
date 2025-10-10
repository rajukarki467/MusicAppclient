import 'package:client/feature/home/model/song_model.dart';
import 'package:client/feature/home/repositories/home_local_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:just_audio/just_audio.dart';

part 'current_song_notifier.g.dart';

@riverpod
class CurrentSongNotifier extends _$CurrentSongNotifier {
  late HomeLocalRepository _homeLocalRepository;
  AudioPlayer? audioPlayer;
  bool isPlaying = false;

  @override
  SongModel? build() {
    _homeLocalRepository = ref.watch(homeLocalRepositoryProvider);
    return null;
  }

  Future<void> updateSong(SongModel song) async {
    await audioPlayer?.stop();

    audioPlayer = AudioPlayer();
    final audioSource = AudioSource.uri(Uri.parse(song.song_url));
    await audioPlayer!.setAudioSource(audioSource);

    // Listen for playback completion
    audioPlayer!.playerStateStream.listen((playerState) {
      if (playerState.processingState == ProcessingState.completed) {
        audioPlayer!.seek(Duration.zero);
        audioPlayer!.pause();
        isPlaying = false;

        if (state != null) {
          state = state!.copyWith(isPlaying: isPlaying);
        }
      }
    });
    _homeLocalRepository.uploadLocalSong(song);

    audioPlayer!.play();
    isPlaying = true;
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
