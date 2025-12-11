// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_form_data.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovieFormData _$MovieFormDataFromJson(Map<String, dynamic> json) =>
    _MovieFormData(
      id: json['id'] as String? ?? '',
      page: (json['page'] as num?)?.toInt() ?? 1,
    );

Map<String, dynamic> _$MovieFormDataToJson(_MovieFormData instance) =>
    <String, dynamic>{
      'id': instance.id,
      'page': instance.page,
    };
