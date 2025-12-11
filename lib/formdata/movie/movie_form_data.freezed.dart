// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_form_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MovieFormData {
  String get id;
  int get page;

  /// Create a copy of MovieFormData
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MovieFormDataCopyWith<MovieFormData> get copyWith =>
      _$MovieFormDataCopyWithImpl<MovieFormData>(
          this as MovieFormData, _$identity);

  /// Serializes this MovieFormData to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MovieFormData &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.page, page) || other.page == page));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, page);

  @override
  String toString() {
    return 'MovieFormData(id: $id, page: $page)';
  }
}

/// @nodoc
abstract mixin class $MovieFormDataCopyWith<$Res> {
  factory $MovieFormDataCopyWith(
          MovieFormData value, $Res Function(MovieFormData) _then) =
      _$MovieFormDataCopyWithImpl;
  @useResult
  $Res call({String id, int page});
}

/// @nodoc
class _$MovieFormDataCopyWithImpl<$Res>
    implements $MovieFormDataCopyWith<$Res> {
  _$MovieFormDataCopyWithImpl(this._self, this._then);

  final MovieFormData _self;
  final $Res Function(MovieFormData) _then;

  /// Create a copy of MovieFormData
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? page = null,
  }) {
    return _then(_self.copyWith(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _MovieFormData extends MovieFormData {
  const _MovieFormData({this.id = '', this.page = 1}) : super._();
  factory _MovieFormData.fromJson(Map<String, dynamic> json) =>
      _$MovieFormDataFromJson(json);

  @override
  @JsonKey()
  final String id;
  @override
  @JsonKey()
  final int page;

  /// Create a copy of MovieFormData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  _$MovieFormDataCopyWith<_MovieFormData> get copyWith =>
      __$MovieFormDataCopyWithImpl<_MovieFormData>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MovieFormDataToJson(
      this,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _MovieFormData &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.page, page) || other.page == page));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, page);

  @override
  String toString() {
    return 'MovieFormData(id: $id, page: $page)';
  }
}

/// @nodoc
abstract mixin class _$MovieFormDataCopyWith<$Res>
    implements $MovieFormDataCopyWith<$Res> {
  factory _$MovieFormDataCopyWith(
          _MovieFormData value, $Res Function(_MovieFormData) _then) =
      __$MovieFormDataCopyWithImpl;
  @override
  @useResult
  $Res call({String id, int page});
}

/// @nodoc
class __$MovieFormDataCopyWithImpl<$Res>
    implements _$MovieFormDataCopyWith<$Res> {
  __$MovieFormDataCopyWithImpl(this._self, this._then);

  final _MovieFormData _self;
  final $Res Function(_MovieFormData) _then;

  /// Create a copy of MovieFormData
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $Res call({
    Object? id = null,
    Object? page = null,
  }) {
    return _then(_MovieFormData(
      id: null == id
          ? _self.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      page: null == page
          ? _self.page
          : page // ignore: cast_nullable_to_non_nullable
              as int,
    ));
  }
}

// dart format on
