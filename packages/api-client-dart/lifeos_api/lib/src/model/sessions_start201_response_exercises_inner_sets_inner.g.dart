// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_start201_response_exercises_inner_sets_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsStart201ResponseExercisesInnerSetsInner
    extends SessionsStart201ResponseExercisesInnerSetsInner {
  @override
  final String id;
  @override
  final int position;
  @override
  final int? reps;
  @override
  final num? weightKg;
  @override
  final int? durationSeconds;
  @override
  final int? distanceMeters;
  @override
  final bool done;

  factory _$SessionsStart201ResponseExercisesInnerSetsInner(
          [void Function(
                  SessionsStart201ResponseExercisesInnerSetsInnerBuilder)?
              updates]) =>
      (SessionsStart201ResponseExercisesInnerSetsInnerBuilder()
            ..update(updates))
          ._build();

  _$SessionsStart201ResponseExercisesInnerSetsInner._(
      {required this.id,
      required this.position,
      this.reps,
      this.weightKg,
      this.durationSeconds,
      this.distanceMeters,
      required this.done})
      : super._();
  @override
  SessionsStart201ResponseExercisesInnerSetsInner rebuild(
          void Function(SessionsStart201ResponseExercisesInnerSetsInnerBuilder)
              updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsStart201ResponseExercisesInnerSetsInnerBuilder toBuilder() =>
      SessionsStart201ResponseExercisesInnerSetsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsStart201ResponseExercisesInnerSetsInner &&
        id == other.id &&
        position == other.position &&
        reps == other.reps &&
        weightKg == other.weightKg &&
        durationSeconds == other.durationSeconds &&
        distanceMeters == other.distanceMeters &&
        done == other.done;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, position.hashCode);
    _$hash = $jc(_$hash, reps.hashCode);
    _$hash = $jc(_$hash, weightKg.hashCode);
    _$hash = $jc(_$hash, durationSeconds.hashCode);
    _$hash = $jc(_$hash, distanceMeters.hashCode);
    _$hash = $jc(_$hash, done.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
            r'SessionsStart201ResponseExercisesInnerSetsInner')
          ..add('id', id)
          ..add('position', position)
          ..add('reps', reps)
          ..add('weightKg', weightKg)
          ..add('durationSeconds', durationSeconds)
          ..add('distanceMeters', distanceMeters)
          ..add('done', done))
        .toString();
  }
}

class SessionsStart201ResponseExercisesInnerSetsInnerBuilder
    implements
        Builder<SessionsStart201ResponseExercisesInnerSetsInner,
            SessionsStart201ResponseExercisesInnerSetsInnerBuilder> {
  _$SessionsStart201ResponseExercisesInnerSetsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  int? _position;
  int? get position => _$this._position;
  set position(int? position) => _$this._position = position;

  int? _reps;
  int? get reps => _$this._reps;
  set reps(int? reps) => _$this._reps = reps;

  num? _weightKg;
  num? get weightKg => _$this._weightKg;
  set weightKg(num? weightKg) => _$this._weightKg = weightKg;

  int? _durationSeconds;
  int? get durationSeconds => _$this._durationSeconds;
  set durationSeconds(int? durationSeconds) =>
      _$this._durationSeconds = durationSeconds;

  int? _distanceMeters;
  int? get distanceMeters => _$this._distanceMeters;
  set distanceMeters(int? distanceMeters) =>
      _$this._distanceMeters = distanceMeters;

  bool? _done;
  bool? get done => _$this._done;
  set done(bool? done) => _$this._done = done;

  SessionsStart201ResponseExercisesInnerSetsInnerBuilder() {
    SessionsStart201ResponseExercisesInnerSetsInner._defaults(this);
  }

  SessionsStart201ResponseExercisesInnerSetsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _position = $v.position;
      _reps = $v.reps;
      _weightKg = $v.weightKg;
      _durationSeconds = $v.durationSeconds;
      _distanceMeters = $v.distanceMeters;
      _done = $v.done;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsStart201ResponseExercisesInnerSetsInner other) {
    _$v = other as _$SessionsStart201ResponseExercisesInnerSetsInner;
  }

  @override
  void update(
      void Function(SessionsStart201ResponseExercisesInnerSetsInnerBuilder)?
          updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsStart201ResponseExercisesInnerSetsInner build() => _build();

  _$SessionsStart201ResponseExercisesInnerSetsInner _build() {
    final _$result = _$v ??
        _$SessionsStart201ResponseExercisesInnerSetsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'SessionsStart201ResponseExercisesInnerSetsInner', 'id'),
          position: BuiltValueNullFieldError.checkNotNull(position,
              r'SessionsStart201ResponseExercisesInnerSetsInner', 'position'),
          reps: reps,
          weightKg: weightKg,
          durationSeconds: durationSeconds,
          distanceMeters: distanceMeters,
          done: BuiltValueNullFieldError.checkNotNull(
              done, r'SessionsStart201ResponseExercisesInnerSetsInner', 'done'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
