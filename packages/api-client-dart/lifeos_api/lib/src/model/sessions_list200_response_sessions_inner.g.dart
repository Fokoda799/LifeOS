// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_list200_response_sessions_inner.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsList200ResponseSessionsInner
    extends SessionsList200ResponseSessionsInner {
  @override
  final String id;
  @override
  final String name;
  @override
  final DateTime startedAt;
  @override
  final DateTime? endedAt;
  @override
  final int exerciseCount;
  @override
  final int doneSets;
  @override
  final num volumeKg;

  factory _$SessionsList200ResponseSessionsInner(
          [void Function(SessionsList200ResponseSessionsInnerBuilder)?
              updates]) =>
      (SessionsList200ResponseSessionsInnerBuilder()..update(updates))._build();

  _$SessionsList200ResponseSessionsInner._(
      {required this.id,
      required this.name,
      required this.startedAt,
      this.endedAt,
      required this.exerciseCount,
      required this.doneSets,
      required this.volumeKg})
      : super._();
  @override
  SessionsList200ResponseSessionsInner rebuild(
          void Function(SessionsList200ResponseSessionsInnerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsList200ResponseSessionsInnerBuilder toBuilder() =>
      SessionsList200ResponseSessionsInnerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsList200ResponseSessionsInner &&
        id == other.id &&
        name == other.name &&
        startedAt == other.startedAt &&
        endedAt == other.endedAt &&
        exerciseCount == other.exerciseCount &&
        doneSets == other.doneSets &&
        volumeKg == other.volumeKg;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, startedAt.hashCode);
    _$hash = $jc(_$hash, endedAt.hashCode);
    _$hash = $jc(_$hash, exerciseCount.hashCode);
    _$hash = $jc(_$hash, doneSets.hashCode);
    _$hash = $jc(_$hash, volumeKg.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionsList200ResponseSessionsInner')
          ..add('id', id)
          ..add('name', name)
          ..add('startedAt', startedAt)
          ..add('endedAt', endedAt)
          ..add('exerciseCount', exerciseCount)
          ..add('doneSets', doneSets)
          ..add('volumeKg', volumeKg))
        .toString();
  }
}

class SessionsList200ResponseSessionsInnerBuilder
    implements
        Builder<SessionsList200ResponseSessionsInner,
            SessionsList200ResponseSessionsInnerBuilder> {
  _$SessionsList200ResponseSessionsInner? _$v;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  DateTime? _startedAt;
  DateTime? get startedAt => _$this._startedAt;
  set startedAt(DateTime? startedAt) => _$this._startedAt = startedAt;

  DateTime? _endedAt;
  DateTime? get endedAt => _$this._endedAt;
  set endedAt(DateTime? endedAt) => _$this._endedAt = endedAt;

  int? _exerciseCount;
  int? get exerciseCount => _$this._exerciseCount;
  set exerciseCount(int? exerciseCount) =>
      _$this._exerciseCount = exerciseCount;

  int? _doneSets;
  int? get doneSets => _$this._doneSets;
  set doneSets(int? doneSets) => _$this._doneSets = doneSets;

  num? _volumeKg;
  num? get volumeKg => _$this._volumeKg;
  set volumeKg(num? volumeKg) => _$this._volumeKg = volumeKg;

  SessionsList200ResponseSessionsInnerBuilder() {
    SessionsList200ResponseSessionsInner._defaults(this);
  }

  SessionsList200ResponseSessionsInnerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _startedAt = $v.startedAt;
      _endedAt = $v.endedAt;
      _exerciseCount = $v.exerciseCount;
      _doneSets = $v.doneSets;
      _volumeKg = $v.volumeKg;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionsList200ResponseSessionsInner other) {
    _$v = other as _$SessionsList200ResponseSessionsInner;
  }

  @override
  void update(
      void Function(SessionsList200ResponseSessionsInnerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsList200ResponseSessionsInner build() => _build();

  _$SessionsList200ResponseSessionsInner _build() {
    final _$result = _$v ??
        _$SessionsList200ResponseSessionsInner._(
          id: BuiltValueNullFieldError.checkNotNull(
              id, r'SessionsList200ResponseSessionsInner', 'id'),
          name: BuiltValueNullFieldError.checkNotNull(
              name, r'SessionsList200ResponseSessionsInner', 'name'),
          startedAt: BuiltValueNullFieldError.checkNotNull(
              startedAt, r'SessionsList200ResponseSessionsInner', 'startedAt'),
          endedAt: endedAt,
          exerciseCount: BuiltValueNullFieldError.checkNotNull(exerciseCount,
              r'SessionsList200ResponseSessionsInner', 'exerciseCount'),
          doneSets: BuiltValueNullFieldError.checkNotNull(
              doneSets, r'SessionsList200ResponseSessionsInner', 'doneSets'),
          volumeKg: BuiltValueNullFieldError.checkNotNull(
              volumeKg, r'SessionsList200ResponseSessionsInner', 'volumeKg'),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
