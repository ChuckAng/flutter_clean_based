// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieListDto _$MovieListDtoFromJson(Map<String, dynamic> json) =>
    _MovieListDto(
      page: (json['page'] as num?)?.toInt() ?? 1,
      results: (json['results'] as List<dynamic>?)
              ?.map((e) => MovieDto.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$MovieListDtoToJson(_MovieListDto instance) =>
    <String, dynamic>{
      'page': instance.page,
      'results': instance.results,
    };
