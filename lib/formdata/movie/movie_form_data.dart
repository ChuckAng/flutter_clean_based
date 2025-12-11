import 'package:freezed_annotation/freezed_annotation.dart';

part 'movie_form_data.freezed.dart';

part 'movie_form_data.g.dart';

@freezed
abstract class MovieFormData with _$MovieFormData {
  const MovieFormData._();

  const factory MovieFormData({
    @Default('') final String id,
    @Default(1) final int page,
  }) = _MovieFormData;

  factory MovieFormData.fromJson(Map<String, dynamic> json) => _$MovieFormDataFromJson(json);
}
