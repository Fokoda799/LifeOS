// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_start201_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsStart201Response extends SessionsStart201Response {
  @override
  final String id;
  @override
  final String name;
  @override
  final String? notes;
  @override
  final DateTime startedAt;
  @override
  final DateTime? endedAt;
  @override
  final BuiltList<SessionsStart201ResponseExercisesInner> exercises;

  factory _$SessionsStart201Response(
          [void Function(SessionsStart201ResponseBuilder)? updates]) =>
      (SessionsStart201ResponseBuilder()..update(updates))._build();

  _$SessionsStart201Response._(
      {required this.id,
      required this.name,
      this.notes,
      required this.startedAt,
      this.endedAt,
      required this.exercises})
      : super._();
  @override
  SessionsStart201Response rebuild(
          void Function(SessionsStart201ResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsStart201ResponseBuilder toBuilder() =>
      SessionsStart201ResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsStart201Response &&
        id == other.id &&
        name == other.name &&
        notes == other.notes &&
        startedAt == other.startedAt &&
        endedAt == other.endedAt &&
        exercises == other.exercises;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, notes.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, endedAt.hashCode);
    _$hash = $jc(_$hash, exercises.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionsStart201Response')
          ..add('id', id)
          ..add('name', name)
          ..add('notes', notes)
          ..add('startedAt', startedAt)
          ..add('endedAt', endedAt)
          ..add('exercises', exercises))
        .toString();
  }
}

class SessionsStart201ResponseBuilder
    implements
        Builder<SessionsStart201Response, SessionsStart201ResponseBuilder> {
  _$SessionsStart201Response? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _notes;
  String? get notes => _$this._notes;
  set notes(String? notes) => _$this._notes = notes;

  DateTime? _startedAt;
  DateTime? get startedAt => _$this._startedAt;
  set startedAt(DateTime? startedAt) => _$this._startedAt = startedAt;

  DateTime? _endedAt;
  DateTime? get endedAt => _$this._endedAt;
  set endedAt(DateTime? endedAt) => _$this._endedAt = endedAt;

  ListBuilder<SessionsStart201ResponseExercisesInner>? _exercises;
  ListBuilder<SessionsStart201ResponseExercisesInner> get exercises =>
      _$this._exercises ??=
          ListBuilder<SessionsStart201ResponseExercisesInner>();
  set exercises(
          ListBuilder<SessionsStart201ResponseExercisesInner>? exercises) =>
      _$this._exercises = exercises;

  SessionsStart201ResponseBuilder() {
    SessionsStart201Response._defaults(this);
  }

  SessionsStart201ResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _notes = $v.notes;
      _startedAt = $v.startedAt;
      _endedAt = $v.endedAt;
      _exercises = $v.exercises.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsStart201Response other) {
    _$v = other as _$SessionsStart201Response;
  }

  @override
  void update(void Function(SessionsStart201ResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsStart201Response build() => _build();

  _$SessionsStart201Response _build() {
    _$SessionsStart201Response _$result;
    try {
      _$result = _$v ??
          _$SessionsStart201Response._(
            id: BuiltValueNullFieldError.checkNotNull(
                id, r'SessionsStart201Response', 'id'),
            name: BuiltValueNullFieldError.checkNotNull(
                name, r'SessionsStart201Response', 'name'),
            notes: notes,
            startedAt: BuiltValueNullFieldError.checkNotNull(
                startedAt, r'SessionsStart201Response', 'startedAt'),
            endedAt: endedAt,
            exercises: exercises.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'exercises';
        exercises.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
            r'SessionsStart201Response', _$failedField, e.toString());
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
