// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieDto _$MovieDtoFromJson(Map<String, dynamic> json) => _MovieDto(
      id: (json['id'] as num?)?.toInt() ?? -1,
      title: json['title'] as String? ?? '',
      overview: json['overview'] as String? ?? '',
      release_date: json['release_date'] as String? ?? '',
      poster_path: json['poster_path'] as String? ?? '',
      vote_average: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
    );

Map<String, dynamic> _$MovieDtoToJson(_MovieDto instance) => <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'overview': instance.overview,
      'release_date': instance.release_date,
      'poster_path': instance.poster_path,
      'vote_average': instance.vote_average,
    };
