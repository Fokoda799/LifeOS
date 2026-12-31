// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_get200_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ProgressGet200Response extends ProgressGet200Response {
  @override
  final BuiltList<ProgressGet200ResponseExercisesInner> exercises;
  @override
  final bool truncated;

  factory _$ProgressGet200Response(
          [void Function(ProgressGet200ResponseBuilder)? updates]) =>
      (ProgressGet200ResponseBuilder()..update(updates))._build();

  _$ProgressGet200Response._({required this.exercises, required this.truncated})
      : super._();
  @override
  ProgressGet200Response rebuild(
          void Function(ProgressGet200ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ProgressGet200ResponseBuilder toBuilder() =>
      ProgressGet200ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ProgressGet200Response &&
        exercises == other.exercises &&
        truncated == other.truncated;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, exercises.hashCode);
    _$hash = $jc(_$hash, truncated.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ProgressGet200Response')
          ..add('exercises', exercises)
          ..add('truncated', truncated))
        .toString();
  }
}

class ProgressGet200ResponseBuilder
    implements Builder<ProgressGet200Response, ProgressGet200ResponseBuilder> {
  _$ProgressGet200Response? _$v;

  ListBuilder<ProgressGet200ResponseExercisesInner>? _exercises;
  ListBuilder<ProgressGet200ResponseExercisesInner> get exercises =>
      _$this._exercises ??= ListBuilder<ProgressGet200ResponseExercisesInner>();
  set exercises(ListBuilder<ProgressGet200ResponseExercisesInner>? exercises) =>
      _$this._exercises = exercises;

  bool? _truncated;
  bool? get truncated => _$this._truncated;
  set truncated(bool? truncated) => _$this._truncated = truncated;

  ProgressGet200ResponseBuilder() {
    ProgressGet200Response._defaults(this);
  }

  ProgressGet200ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _exercises = $v.exercises.toBuilder();
      _truncated = $v.truncated;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ProgressGet200Response other) {
    _$v = other as _$ProgressGet200Response;
  }

  @override
  void update(void Function(ProgressGet200ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ProgressGet200Response build() => _build();

  _$ProgressGet200Response _build() {
    _$ProgressGet200Response _$result;
    try {
      _$result = _$v ??
          _$ProgressGet200Response._(
            exercises: exercises.build(),
            truncated: BuiltValueNullFieldError.checkNotNull(
                truncated, r'ProgressGet200Response', 'truncated'),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'exercises';
        exercises.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'ProgressGet200Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
