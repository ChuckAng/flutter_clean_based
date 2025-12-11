import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/entities/movie_entity.dart';

part 'home_state.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default([]) List<MovieEntity> movies,
    @Default(1) int currentPage,
    @Default(false) bool isLoading,
    @Default(false) bool hasMore,
  }) = _HomeState;
}
