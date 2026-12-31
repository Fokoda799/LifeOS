// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_add_exercise_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsAddExerciseRequest extends SessionsAddExerciseRequest {
  @override
  final String exerciseId;

  factory _$SessionsAddExerciseRequest(
          [void Function(SessionsAddExerciseRequestBuilder)? updates]) =>
      (SessionsAddExerciseRequestBuilder()..update(updates))._build();

  _$SessionsAddExerciseRequest._({required this.exerciseId}) : super._();
  @override
  SessionsAddExerciseRequest rebuild(
          void Function(SessionsAddExerciseRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsAddExerciseRequestBuilder toBuilder() =>
      SessionsAddExerciseRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsAddExerciseRequest &&
        exerciseId == other.exerciseId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, exerciseId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionsAddExerciseRequest')
          ..add('exerciseId', exerciseId))
        .toString();
  }
}

class SessionsAddExerciseRequestBuilder
    implements
        Builder<SessionsAddExerciseRequest, SessionsAddExerciseRequestBuilder> {
  _$SessionsAddExerciseRequest? _$v;

  String? _exerciseId;
  String? get exerciseId => _$this._exerciseId;
  set exerciseId(String? exerciseId) => _$this._exerciseId = exerciseId;

  SessionsAddExerciseRequestBuilder() {
    SessionsAddExerciseRequest._defaults(this);
  }

  SessionsAddExerciseRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _exerciseId = $v.exerciseId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsAddExerciseRequest other) {
    _$v = other as _$SessionsAddExerciseRequest;
  }

  @override
  void update(void Function(SessionsAddExerciseRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsAddExerciseRequest build() => _build();

  _$SessionsAddExerciseRequest _build() {
    final _$result = _$v ??
        _$SessionsAddExerciseRequest._(
          exerciseId: BuiltValueNullFieldError.checkNotNull(
              exerciseId, r'SessionsAddExerciseRequest', 'exerciseId'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
