import 'package:my_tmdb/core/providers/providers.dart';
import 'package:my_tmdb/formdata/movie/movie_form_data.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'home_state.dart';

part 'home_view_model.g.dart';

@riverpod
class HomeViewModel extends _$HomeViewModel {
  @override
  HomeState build() => const HomeState();

  Future<void> initMovies() async {
    final useCase = ref.read(getMovieUseCaseProvider);

    final data = MovieFormData(page: 1);
    state = state.copyWith(isLoading: true);
    try {
      final movies = await useCase.load(data);
      state = state.copyWith(
        isLoading: false,
        currentPage: 1,
        movies: movies,
        hasMore: movies.isNotEmpty,
      );
    } catch (e, st) {
      state = state.copyWith(
        isLoading: false
      );
    }
  }

  Future<void> loadMore({int page = 1}) async {
    if (state.isLoading || !state.hasMore) return;

    final useCase = ref.read(getMovieUseCaseProvider);
    state = state.copyWith(isLoading: true);
    try {
      final data = MovieFormData(page: page);
      final newMovies = await useCase.load(data);
      state = state.copyWith(
        movies: [...state.movies, ...newMovies],
        isLoading: false,
        currentPage: page,
        hasMore: newMovies.isNotEmpty,
      );
    } catch (e, st) {
      state = state.copyWith(
          isLoading: false
      );
    }
  }
}
