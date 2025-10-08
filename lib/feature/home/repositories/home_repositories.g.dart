// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'home_repositories.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(homeRepositories)
const homeRepositoriesProvider = HomeRepositoriesProvider._();

final class HomeRepositoriesProvider
    extends
        $FunctionalProvider<
          HomeRepositories,
          HomeRepositories,
          HomeRepositories
        >
    with $Provider<HomeRepositories> {
  const HomeRepositoriesProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'homeRepositoriesProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$homeRepositoriesHash();

  @$internal
  @override
  $ProviderElement<HomeRepositories> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  HomeRepositories create(Ref ref) {
    return homeRepositories(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(HomeRepositories value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<HomeRepositories>(value),
    );
  }
}

String _$homeRepositoriesHash() => r'df4e2c3f9ccdbb8c164f080543976ca810183160';
