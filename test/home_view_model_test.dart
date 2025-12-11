import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:my_tmdb/core/providers/providers.dart';
import 'package:my_tmdb/features/home/domain/entities/movie_entity.dart';
import 'package:my_tmdb/features/home/domain/usecases/get_movie.dart';
import 'package:my_tmdb/features/home/presentation/home_view_model.dart';
import 'package:my_tmdb/formdata/movie/movie_form_data.dart';
import 'package:riverpod/riverpod.dart';

class MockGetMovieUseCase extends Mock implements GetMovieUseCase {}
class FakeMovieFormData extends Fake implements MovieFormData {}

void main() {
  late ProviderContainer container;
  late MockGetMovieUseCase mockUseCase;

  setUp(() {
    mockUseCase = MockGetMovieUseCase();
    registerFallbackValue(FakeMovieFormData());

    container = ProviderContainer(overrides: [
      getMovieUseCaseProvider.overrideWithValue(mockUseCase)
    ]);
  });

  tearDown(() {
    container.dispose();
  });

  test('initMovies loads first page correctly', () async {
    when(() => mockUseCase.load(any())).thenAnswer(
          (_) async => [
        MovieEntity(title: 'Movie A'),
            MovieEntity(title: 'Movie B'),
      ],
    );

    final vm = container.read(homeViewModelProvider.notifier);

    await vm.initMovies();

    final state = container.read(homeViewModelProvider);

    expect(state.isLoading, false);
    expect(state.currentPage, 1);
    expect(state.movies.length, 2);
    expect(state.hasMore, true);
  });

  test('loadMore appends movies when hasMore = true', () async {
    when(() => mockUseCase.load(any()))
        .thenAnswer((_) async => [MovieEntity(title: 'More Movie')]);

    final vm = container.read(homeViewModelProvider.notifier);

    // Fake initial state
    vm.state = vm.state.copyWith(
      movies: [MovieEntity(title: 'Movie A')],
      currentPage: 1,
      hasMore: true,
    );

    await vm.loadMore(page: 2);

    final state = container.read(homeViewModelProvider);

    expect(state.movies.length, 2);
    expect(state.movies.last.title, 'More Movie');
    expect(state.currentPage, 2);
    expect(state.hasMore, true);
  });
}
