import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_tmdb/features/home/data/datasources/home_api_service.dart';
import 'package:my_tmdb/features/home/data/datasources/home_api_service_impl.dart';
import 'package:my_tmdb/features/home/data/repositories/home_repo_impl.dart';
import 'package:my_tmdb/features/home/domain/repositories/home_repo.dart';
import 'package:my_tmdb/features/home/domain/usecases/get_movie.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../api_config.dart';

part 'providers.g.dart';

@riverpod
Dio dio(Ref ref) {
  final dio = Dio(BaseOptions(baseUrl: ApiConfig.baseUrl, headers: {
    'Authorization': 'Bearer ${ApiConfig.accessToken}',
  }));

  return dio;
}

@riverpod
HomeApiService homeApiService(Ref ref) {
  return HomeApiServiceImpl(ref.watch(dioProvider));
}

@riverpod
HomeRepo homeRepo(Ref ref) {
  return HomeRepoImpl(ref.watch(homeApiServiceProvider));
}

@riverpod
GetMovieUseCase getMovieUseCase(Ref ref) {
  return GetMovieUseCase(ref.watch(homeRepoProvider));
}
