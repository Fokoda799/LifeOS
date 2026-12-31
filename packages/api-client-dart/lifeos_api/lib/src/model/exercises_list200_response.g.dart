// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercises_list200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ExercisesList200Response extends ExercisesList200Response {
  @override
  final BuiltList<ExercisesList200ResponseExercisesInner> exercises;

  factory _$ExercisesList200Response(
          [void Function(ExercisesList200ResponseBuilder)? updates]) =>
      (ExercisesList200ResponseBuilder()..update(updates))._build();

  _$ExercisesList200Response._({required this.exercises}) : super._();
  @override
  ExercisesList200Response rebuild(
          void Function(ExercisesList200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ExercisesList200ResponseBuilder toBuilder() =>
      ExercisesList200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ExercisesList200Response && exercises == other.exercises;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, exercises.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ExercisesList200Response')
          ..add('exercises', exercises))
        .toString();
  }
}

class ExercisesList200ResponseBuilder
    implements
        Builder<ExercisesList200Response, ExercisesList200ResponseBuilder> {
  _$ExercisesList200Response? _$v;

  ListBuilder<ExercisesList200ResponseExercisesInner>? _exercises;
  ListBuilder<ExercisesList200ResponseExercisesInner> get exercises =>
      _$this._exercises ??=
          ListBuilder<ExercisesList200ResponseExercisesInner>();
  set exercises(
          ListBuilder<ExercisesList200ResponseExercisesInner>? exercises) =>
      _$this._exercises = exercises;

  ExercisesList200ResponseBuilder() {
    ExercisesList200Response._defaults(this);
  }

  ExercisesList200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _exercises = $v.exercises.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ExercisesList200Response other) {
    _$v = other as _$ExercisesList200Response;
  }

  @override
  void update(void Function(ExercisesList200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ExercisesList200Response build() => _build();

  _$ExercisesList200Response _build() {
    _$ExercisesList200Response _$result;
    try {
      _$result = _$v ??
          _$ExercisesList200Response._(
            exercises: exercises.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'exercises';
        exercises.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ExercisesList200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
