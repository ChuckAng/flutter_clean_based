// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovieDto {
  int get id;
  String get title;
  String get overview;
  String get release_date;
  String get poster_path;
  double get vote_average;

  /// Create a copy of MovieDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MovieDtoCopyWith<MovieDto> get copyWith =>
      _$MovieDtoCopyWithImpl<MovieDto>(this as MovieDto, _$identity);

  /// Serializes this MovieDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MovieDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.release_date, release_date) ||
                other.release_date == release_date) &&
            (identical(other.poster_path, poster_path) ||
                other.poster_path == poster_path) &&
            (identical(other.vote_average, vote_average) ||
                other.vote_average == vote_average));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, overview,
      release_date, poster_path, vote_average);

  @override
  String toString() {
    return 'MovieDto(id: $id, title: $title, overview: $overview, release_date: $release_date, poster_path: $poster_path, vote_average: $vote_average)';
  }
}

/// @nodoc
abstract mixin class $MovieDtoCopyWith<$Res> {
  factory $MovieDtoCopyWith(MovieDto value, $Res Function(MovieDto) _then) =
      _$MovieDtoCopyWithImpl;
  @useResult
  $Res call(
      {int id,
      String title,
      String overview,
      String release_date,
      String poster_path,
      double vote_average});
}

/// @nodoc
class _$MovieDtoCopyWithImpl<$Res> implements $MovieDtoCopyWith<$Res> {
  _$MovieDtoCopyWithImpl(this._self, this._then);

  final MovieDto _self;
  final $Res Function(MovieDto) _then;

  /// Create a copy of MovieDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? overview = null,
    Object? release_date = null,
    Object? poster_path = null,
    Object? vote_average = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      release_date: null == release_date
          ? _self.release_date
          : release_date // ignore: cast_nullable_to_non_nullable
              as String,
      poster_path: null == poster_path
          ? _self.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String,
      vote_average: null == vote_average
          ? _self.vote_average
          : vote_average // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _MovieDto implements MovieDto {
  const _MovieDto(
      {this.id = -1,
      this.title = '',
      this.overview = '',
      this.release_date = '',
      this.poster_path = '',
      this.vote_average = 0.0});
  factory _MovieDto.fromJson(Map<String, dynamic> json) =>
      _$MovieDtoFromJson(json);

  @override
  @JsonKey()
  final int id;
  @override
  @JsonKey()
  final String title;
  @override
  @JsonKey()
  final String overview;
  @override
  @JsonKey()
  final String release_date;
  @override
  @JsonKey()
  final String poster_path;
  @override
  @JsonKey()
  final double vote_average;

  /// Create a copy of MovieDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MovieDtoCopyWith<_MovieDto> get copyWith =>
      __$MovieDtoCopyWithImpl<_MovieDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MovieDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MovieDto &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.release_date, release_date) ||
                other.release_date == release_date) &&
            (identical(other.poster_path, poster_path) ||
                other.poster_path == poster_path) &&
            (identical(other.vote_average, vote_average) ||
                other.vote_average == vote_average));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, title, overview,
      release_date, poster_path, vote_average);

  @override
  String toString() {
    return 'MovieDto(id: $id, title: $title, overview: $overview, release_date: $release_date, poster_path: $poster_path, vote_average: $vote_average)';
  }
}

/// @nodoc
abstract mixin class _$MovieDtoCopyWith<$Res>
    implements $MovieDtoCopyWith<$Res> {
  factory _$MovieDtoCopyWith(_MovieDto value, $Res Function(_MovieDto) _then) =
      __$MovieDtoCopyWithImpl;
  @override
  @useResult
  $Res call(
      {int id,
      String title,
      String overview,
      String release_date,
      String poster_path,
      double vote_average});
}

/// @nodoc
class __$MovieDtoCopyWithImpl<$Res> implements _$MovieDtoCopyWith<$Res> {
  __$MovieDtoCopyWithImpl(this._self, this._then);

  final _MovieDto _self;
  final $Res Function(_MovieDto) _then;

  /// Create a copy of MovieDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? overview = null,
    Object? release_date = null,
    Object? poster_path = null,
    Object? vote_average = null,
  }) {
    return _then(_MovieDto(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      title: null == title
          ? _self.title
          : title // ignore: cast_nullable_to_non_nullable
              as String,
      overview: null == overview
          ? _self.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      release_date: null == release_date
          ? _self.release_date
          : release_date // ignore: cast_nullable_to_non_nullable
              as String,
      poster_path: null == poster_path
          ? _self.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String,
      vote_average: null == vote_average
          ? _self.vote_average
          : vote_average // ignore: cast_nullable_to_non_nullable
              as double,
    ));
  }
}

// dart format on
