// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sessions_add_set_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SessionsAddSetRequest extends SessionsAddSetRequest {
  @override
  final int? reps;
  @override
  final num? weightKg;
  @override
  final int? durationSeconds;
  @override
  final int? distanceMeters;
  @override
  final bool? done;

  factory _$SessionsAddSetRequest(
          [void Function(SessionsAddSetRequestBuilder)? updates]) =>
      (SessionsAddSetRequestBuilder()..update(updates))._build();

  _$SessionsAddSetRequest._(
      {this.reps,
      this.weightKg,
      this.durationSeconds,
      this.distanceMeters,
      this.done})
      : super._();
  @override
  SessionsAddSetRequest rebuild(
          void Function(SessionsAddSetRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionsAddSetRequestBuilder toBuilder() =>
      SessionsAddSetRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionsAddSetRequest &&
        reps == other.reps &&
        weightKg == other.weightKg &&
        durationSeconds == other.durationSeconds &&
        distanceMeters == other.distanceMeters &&
        done == other.done;
  }

  @override
  int get hashCode {
    var _$hash = 0;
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
    return (newBuiltValueToStringHelper(r'SessionsAddSetRequest')
          ..add('reps', reps)
          ..add('weightKg', weightKg)
          ..add('durationSeconds', durationSeconds)
          ..add('distanceMeters', distanceMeters)
          ..add('done', done))
        .toString();
  }
}

class SessionsAddSetRequestBuilder
    implements Builder<SessionsAddSetRequest, SessionsAddSetRequestBuilder> {
  _$SessionsAddSetRequest? _$v;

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

  SessionsAddSetRequestBuilder() {
    SessionsAddSetRequest._defaults(this);
  }

  SessionsAddSetRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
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
  void replace(SessionsAddSetRequest other) {
    _$v = other as _$SessionsAddSetRequest;
  }

  @override
  void update(void Function(SessionsAddSetRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionsAddSetRequest build() => _build();

  _$SessionsAddSetRequest _build() {
    final _$result = _$v ??
        _$SessionsAddSetRequest._(
          reps: reps,
          weightKg: weightKg,
          durationSeconds: durationSeconds,
          distanceMeters: distanceMeters,
          done: done,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
