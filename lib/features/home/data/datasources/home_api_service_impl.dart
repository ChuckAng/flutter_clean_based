import 'package:dio/dio.dart';
import 'package:my_tmdb/features/home/data/datasources/home_api_service.dart';
import 'package:my_tmdb/features/home/data/models/movie_list_dto.dart';

import '../../../../formdata/movie/movie_form_data.dart';

class HomeApiServiceImpl implements HomeApiService {
  final Dio dio;

  HomeApiServiceImpl(this.dio);

  @override
  Future<MovieListDto> getMovies(MovieFormData data) async {
    final res = await dio.get('/movie/popular', queryParameters: {'page': data.page});

    return MovieListDto.fromJson(res.data);
  }
}