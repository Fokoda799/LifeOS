// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_start201_response_exercises_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsStart201ResponseExercisesInner
    extends SessionsStart201ResponseExercisesInner {
  @override
  final String id;
  @override
  final String exerciseId;
  @override
  final int position;
  @override
  final BuiltList<SessionsStart201ResponseExercisesInnerSetsInner> sets;

  factory _$SessionsStart201ResponseExercisesInner(
          [void Function(SessionsStart201ResponseExercisesInnerBuilder)?
              updates]) =>
      (SessionsStart201ResponseExercisesInnerBuilder()..update(updates))
          ._build();

  _$SessionsStart201ResponseExercisesInner._(
      {required this.id,
      required this.exerciseId,
      required this.position,
      required this.sets})
      : super._();
  @override
  SessionsStart201ResponseExercisesInner rebuild(
          void Function(SessionsStart201ResponseExercisesInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsStart201ResponseExercisesInnerBuilder toBuilder() =>
      SessionsStart201ResponseExercisesInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsStart201ResponseExercisesInner &&
        id == other.id &&
        exerciseId == other.exerciseId &&
        position == other.position &&
        sets == other.sets;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, exerciseId.hashCode);
    _$hash = $jc(_$hash, position.hashCode);
    _$hash = $jc(_$hash, sets.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'SessionsStart201ResponseExercisesInner')
          ..add('id', id)
          ..add('exerciseId', exerciseId)
          ..add('position', position)
          ..add('sets', sets))
        .toString();
  }
}

class SessionsStart201ResponseExercisesInnerBuilder
    implements
        Builder<SessionsStart201ResponseExercisesInner,
            SessionsStart201ResponseExercisesInnerBuilder> {
  _$SessionsStart201ResponseExercisesInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _exerciseId;
  String? get exerciseId => _$this._exerciseId;
  set exerciseId(String? exerciseId) => _$this._exerciseId = exerciseId;

  int? _position;
  int? get position => _$this._position;
  set position(int? position) => _$this._position = position;

  ListBuilder<SessionsStart201ResponseExercisesInnerSetsInner>? _sets;
  ListBuilder<SessionsStart201ResponseExercisesInnerSetsInner> get sets =>
      _$this._sets ??=
          ListBuilder<SessionsStart201ResponseExercisesInnerSetsInner>();
  set sets(
          ListBuilder<SessionsStart201ResponseExercisesInnerSetsInner>? sets) =>
      _$this._sets = sets;

  SessionsStart201ResponseExercisesInnerBuilder() {
    SessionsStart201ResponseExercisesInner._defaults(this);
  }

  SessionsStart201ResponseExercisesInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _exerciseId = $v.exerciseId;
      _position = $v.position;
      _sets = $v.sets.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsStart201ResponseExercisesInner other) {
    _$v = other as _$SessionsStart201ResponseExercisesInner;
  }

  @override
  void update(
      void Function(SessionsStart201ResponseExercisesInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsStart201ResponseExercisesInner build() => _build();

  _$SessionsStart201ResponseExercisesInner _build() {
    _$SessionsStart201ResponseExercisesInner _$result;
    try {
      _$result = _$v ??
          _$SessionsStart201ResponseExercisesInner._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'SessionsStart201ResponseExercisesInner', 'id'),
            exerciseId: BuiltValueNullFieldError.checkNotNull(exerciseId,
                r'SessionsStart201ResponseExercisesInner', 'exerciseId'),
            position: BuiltValueNullFieldError.checkNotNull(position,
                r'SessionsStart201ResponseExercisesInner', 'position'),
            sets: sets.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'sets';
        sets.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionsStart201ResponseExercisesInner',
            _$failedField,
            e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
