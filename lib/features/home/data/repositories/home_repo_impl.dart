import 'package:my_tmdb/features/home/data/models/movie_dto.dart';
import 'package:my_tmdb/features/home/domain/entities/movie_entity.dart';

import '../../../../formdata/movie/movie_form_data.dart';
import '../../domain/repositories/home_repo.dart';
import '../datasources/home_api_service.dart';

class HomeRepoImpl implements HomeRepo {
  final HomeApiService apiService;

  HomeRepoImpl(this.apiService);

  @override
  Future<List<MovieEntity>> getHomeMovies(MovieFormData data) async {
    final movies = await apiService.getMovies(data);

    return movies.results.map((movie) => movie.toEntity()).toList();
  }
}