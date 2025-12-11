import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie_entity.freezed.dart';

@freezed
abstract class MovieEntity with _$MovieEntity {
  const factory MovieEntity({
    @Default(-1) int id,
    @Default('') String title,
    @Default('') String overview,
    @Default('') String releaseDate,
    @Default('') String posterPath,
    @Default(0.0) double rating,
  }) = _MovieEntity;
}