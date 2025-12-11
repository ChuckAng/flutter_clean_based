import 'package:my_tmdb/features/home/domain/entities/movie_entity.dart';
import 'package:my_tmdb/formdata/movie/movie_form_data.dart';

import '../repositories/home_repo.dart';

class GetMovieUseCase {
  final HomeRepo repo;

  GetMovieUseCase(this.repo);

  Future<List<MovieEntity>> load(MovieFormData data) async {
    return await repo.getHomeMovies(data);
  }
}