import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:my_tmdb/core/api_config.dart';
import 'package:my_tmdb/features/home/domain/entities/movie_entity.dart';

part 'movie_dto.freezed.dart';

part 'movie_dto.g.dart';

@freezed
abstract class MovieDto with _$MovieDto {
  const factory MovieDto({
    @Default(-1) int id,
    @Default('') String title,
    @Default('') String overview,
    @Default('') String release_date,
    @Default('') String poster_path,
    @Default(0.0) double vote_average,
  }) = _MovieDto;

  factory MovieDto.fromJson(Map<String, dynamic> json) => _$MovieDtoFromJson(json);
}

extension Mapper on MovieDto {
  MovieEntity toEntity() {
    return MovieEntity(
      id: id,
      title: title,
      overview: overview,
      releaseDate: release_date,
      rating: vote_average,
      posterPath: '${ApiConfig.baseImgUrl}$poster_path'
    );
  }
}
