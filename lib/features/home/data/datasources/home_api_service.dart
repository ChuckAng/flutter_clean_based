import '../../../../formdata/movie/movie_form_data.dart';
import '../models/movie_list_dto.dart';

abstract class HomeApiService {
  Future<MovieListDto> getMovies(MovieFormData data);
}