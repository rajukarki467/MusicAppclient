import 'dart:io';
import 'dart:ui';

import 'package:client/core/providers/current_user_notifier.dart';
import 'package:client/core/utils/showSnackBar.dart';
import 'package:client/feature/home/model/fav_song_model.dart';
import 'package:client/feature/home/model/song_model.dart';
import 'package:client/feature/home/repositories/home_local_repository.dart';
import 'package:client/feature/home/repositories/home_repositories.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_viewmodel.g.dart';

@riverpod
Future<List<SongModel>> getAllSongs(ref) async {
  final token = ref.watch(currentUserProvider.select((user) => user!.token));
  final res = await ref
      .watch(homeRepositoriesProvider)
      .getAllSongs(token: token);

  return switch (res) {
    Left(value: final l) => throw l,
    Right(value: final r) => r,
    _ => throw Exception('Unexpected result type: $res'),
  };
}

@riverpod
Future<List<SongModel>> getFavSongs(ref) async {
  final token = ref.watch(currentUserProvider.select((user) => user!.token));
  final res = await ref
      .watch(homeRepositoriesProvider)
      .getFavSongs(token: token);

  return switch (res) {
    Left(value: final l) => throw l,
    Right(value: final r) => r,
    _ => throw Exception('Unexpected result type: $res'),
  };
}

@riverpod
class HomeViewModel extends _$HomeViewModel {
  late final HomeRepositories _homeRepositories = ref.watch(
    homeRepositoriesProvider,
  );
  late final HomeLocalRepository _homeLocalRepository = ref.watch(
    homeLocalRepositoryProvider,
  );

  @override
  AsyncValue? build() {
    return null;
  }

  Future<void> uploadSong({
    required File selectedAudio,
    required File selectedThumbnails,
    required String songName,
    required String artist,
    required Color selectedColor,
  }) async {
    state = const AsyncValue.loading();
    final res = await _homeRepositories.uploadSong(
      selectedAudio: selectedAudio,
      selectedThumbnails: selectedThumbnails,
      songName: songName,
      artist: artist,
      hexCode: rgbToHex(selectedColor),
      token: ref.read(currentUserProvider)!.token,
    );

    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
        l.message,
        StackTrace.current,
      ),
      Right(value: final r) => state = AsyncValue.data(r),
    };
    // print(val);
  }

  List<SongModel> getRecentlyPlayedSong() {
    return _homeLocalRepository.loadSong();
  }

  Future<void> favSong({required String songId}) async {
    state = const AsyncValue.loading();
    final res = await _homeRepositories.favoriteSongs(
      token: ref.read(currentUserProvider)!.token,
      songId: songId,
    );

    final val = switch (res) {
      Left(value: final l) => state = AsyncValue.error(
        l.message,
        StackTrace.current,
      ),
      Right(value: final r) => _favSongSuccess(r, songId),
    };

    // print(val);
  }

  AsyncValue _favSongSuccess(bool isFavorited, String songId) {
    final userNotifier = ref.read(currentUserProvider.notifier);

    if (isFavorited) {
      userNotifier.addUser(
        ref
            .read(currentUserProvider)!
            .copyWith(
              favorites: [
                ...ref.read(currentUserProvider)!.favorites,
                FavSongModel(id: '', song_id: songId, user_id: ''),
              ],
            ),
      );
    } else {
      userNotifier.addUser(
        ref
            .read(currentUserProvider)!
            .copyWith(
              favorites: ref
                  .read(currentUserProvider)!
                  .favorites
                  .where((fav) => fav.song_id != songId)
                  .toList(),
            ),
      );
    }
    ref.invalidate(getFavSongsProvider);
    return state = AsyncValue.data(isFavorited);
  }
}
