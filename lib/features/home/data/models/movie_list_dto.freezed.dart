// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovieListDto {
  int get page;
  List<MovieDto> get results;

  /// Create a copy of MovieListDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MovieListDtoCopyWith<MovieListDto> get copyWith =>
      _$MovieListDtoCopyWithImpl<MovieListDto>(
          this as MovieListDto, _$identity);

  /// Serializes this MovieListDto to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MovieListDto &&
            (identical(other.page, page) || other.page == page) &&
            const DeepCollectionEquality().equals(other.results, results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, page, const DeepCollectionEquality().hash(results));

  @override
  String toString() {
    return 'MovieListDto(page: $page, results: $results)';
  }
}

/// @nodoc
abstract mixin class $MovieListDtoCopyWith<$Res> {
  factory $MovieListDtoCopyWith(
          MovieListDto value, $Res Function(MovieListDto) _then) =
      _$MovieListDtoCopyWithImpl;
  @useResult
  $Res call({int page, List<MovieDto> results});
}

/// @nodoc
class _$MovieListDtoCopyWithImpl<$Res> implements $MovieListDtoCopyWith<$Res> {
  _$MovieListDtoCopyWithImpl(this._self, this._then);

  final MovieListDto _self;
  final $Res Function(MovieListDto) _then;

  /// Create a copy of MovieListDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? page = null,
    Object? results = null,
  }) {
    return _then(_self.copyWith(
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _self.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<MovieDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _MovieListDto implements MovieListDto {
  const _MovieListDto({this.page = 1, final List<MovieDto> results = const []})
      : _results = results;
  factory _MovieListDto.fromJson(Map<String, dynamic> json) =>
      _$MovieListDtoFromJson(json);

  @override
  @JsonKey()
  final int page;
  final List<MovieDto> _results;
  @override
  @JsonKey()
  List<MovieDto> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  /// Create a copy of MovieListDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MovieListDtoCopyWith<_MovieListDto> get copyWith =>
      __$MovieListDtoCopyWithImpl<_MovieListDto>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MovieListDtoToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MovieListDto &&
            (identical(other.page, page) || other.page == page) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, page, const DeepCollectionEquality().hash(_results));

  @override
  String toString() {
    return 'MovieListDto(page: $page, results: $results)';
  }
}

/// @nodoc
abstract mixin class _$MovieListDtoCopyWith<$Res>
    implements $MovieListDtoCopyWith<$Res> {
  factory _$MovieListDtoCopyWith(
          _MovieListDto value, $Res Function(_MovieListDto) _then) =
      __$MovieListDtoCopyWithImpl;
  @override
  @useResult
  $Res call({int page, List<MovieDto> results});
}

/// @nodoc
class __$MovieListDtoCopyWithImpl<$Res>
    implements _$MovieListDtoCopyWith<$Res> {
  __$MovieListDtoCopyWithImpl(this._self, this._then);

  final _MovieListDto _self;
  final $Res Function(_MovieListDto) _then;

  /// Create a copy of MovieListDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? page = null,
    Object? results = null,
  }) {
    return _then(_MovieListDto(
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _self._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<MovieDto>,
    ));
  }
}

// dart format on
