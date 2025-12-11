import 'package:my_tmdb/features/home/domain/entities/movie_entity.dart';

import '../../../../formdata/movie/movie_form_data.dart';

abstract class HomeRepo {
  Future<List<MovieEntity>> getHomeMovies(MovieFormData data);
}